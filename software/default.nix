{
  pkgs ? import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/refs/tags/22.11.tar.gz";
    sha256 = "sha256:11w3wn2yjhaa5pv20gbfbirvjq6i3m7pqrq2msf0g7cv44vijwgw";
  }) {}
}:

with pkgs;

let
  packages = rec {
    platform = "zcu104";
    # bitstream = "backstabbing";
    bitstream = "bfx";
    # bitstream = "decim";
    atf_patch = "on";
    # atf_patch = "off";
    #artifacts
    artifacts = callPackage ./pkgs/artifacts/artifacts.nix {};
    # tools
    aarch64-none-elf = callPackage ./pkgs/toolchains/aarch64-none-elf-11-3.nix {};
    arm-none-eabi = callPackage ./pkgs/toolchains/arm-none-eabi-13-3.nix {};
    bootgen = callPackage ./pkgs/bootgen/bootgen.nix 
    {
      toolchain = aarch64-none-elf; 
    };
    # buildroot = callPackage ./pkgs/buildroot/buildroot.nix { inherit artifacts; inherit platform; };

    # firmwares
    baremetal_1 = callPackage ./pkgs/guest/baremetal_1-guest.nix 
    {
      toolchain = aarch64-none-elf;
      inherit artifacts;
      inherit platform;
    };

    baremetal_2 = callPackage ./pkgs/guest/baremetal_2-guest.nix 
    {
      toolchain = aarch64-none-elf;
      inherit artifacts;
      inherit platform;
    };

    linux = callPackage ./pkgs/guest/linux-guest.nix 
    { 
      toolchain = aarch64-none-elf; 
      inherit artifacts; 
      inherit platform; 
    };

    bao = callPackage ./pkgs/bao/bao.nix
    {
      toolchain = aarch64-none-elf;
      vm1 = baremetal_1;
      vm2 = linux;
      #vm2 = baremetal_2;
      inherit artifacts;
      inherit platform;
    };

    r5_baremetal = callPackage ./pkgs/rpu/r5_baremetal.nix
    {
      toolchain = arm-none-eabi;
      inherit artifacts;
      inherit platform;
    };

    atf = callPackage ./pkgs/atf/atf.nix 
    { 
      toolchain = aarch64-none-elf; 
      inherit artifacts;
      inherit atf_patch;
    };

    uboot = callPackage ./pkgs/u-boot/u-boot.nix
    {
      toolchain = aarch64-none-elf;
      inherit artifacts;
    };
    
    xilinx_firmware = callPackage ./pkgs/firmware/firmware.nix 
    { 
      inherit artifacts; 
      inherit platform;
    }; 

    gen_sd = callPackage ./pkgs/gen_sd/gen_sd.nix 
    { 
      inherit artifacts; 
      inherit bao; 
      inherit bootgen; 
      inherit xilinx_firmware; 
      inherit atf; 
      inherit bitstream;
      inherit r5_baremetal;
      inherit uboot;
    };
    
    inherit pkgs; # similar to `pkgs = pkgs;` This lets callers use the nixpkgs version defined in this file.
    
    sen_sd = writeTextFile { 
      name = "send_sd.sh";
      executable = true;
      text = ''
        #!/bin/bash

        export BAO_SDCARD=/media/$USER/BOOT
        
        if [ -d $BAO_SDCARD ]
            then  
                sudo rm -r $BAO_SDCARD/*
                sudo cp -r ${gen_sd}/boot_partition/* $BAO_SDCARD
                # Not needed for booting, just for testing porpuses to load baremetal without bao
                sudo cp ${baremetal_1}/baremetal1.bin $BAO_SDCARD
                # Not needed for booting, just for testing porpuses to load baremetal without bao
                sudo cp ${baremetal_2}/baremetal2.bin $BAO_SDCARD
                # Not needed for booting, just for testing porpuses to load linux without bao
                sudo cp ${linux}/linux.bin $BAO_SDCARD
                # Not needed for booting, just for testing porpuses to load R5 code independently at u-boot
                # sudo cp ${r5_baremetal}/r5_baremetal.bin $BAO_SDCARD
                umount $BAO_SDCARD
                echo $'\e[1;32m SD Card flashed!\e[0m'
            else
                echo $'\e[1;31m SD Card not mounted!\e[0m'
        fi
      '';
    };
  };
in
  packages


