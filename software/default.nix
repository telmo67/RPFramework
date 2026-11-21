{
  pkgs ? import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/refs/tags/22.11.tar.gz";
    sha256 = "sha256:11w3wn2yjhaa5pv20gbfbirvjq6i3m7pqrq2msf0g7cv44vijwgw";
  }) {},
  platform ? "zcu104",
  setup ? "linux_solo",
  profiler ? true,
}:

with pkgs;

let
  selectedProfiler = profiler;

  setups = import ./setups.nix;

  selectedSetup =
    if builtins.hasAttr setup setups
    then builtins.getAttr setup setups
    else throw "Unknown setup '${setup}'. Available: ${builtins.concatStringsSep ", " (builtins.attrNames setups)}";

  selectedPlatform =
    if builtins.elem platform [ "zcu102" "zcu104" ]
    then platform
    else throw "Unsupported platform '${platform}'. Expected zcu102 or zcu104.";

  packages = rec {
    platform = selectedPlatform;
    profiler = selectedProfiler;
    bitstream = if profiler then "profile" else null;

    #artifacts
    artifacts = callPackage ./pkgs/artifacts/artifacts.nix {};

    # tools
    aarch64-none-elf = callPackage ./pkgs/toolchains/aarch64-none-elf-11-3.nix {};
    arm-none-eabi = callPackage ./pkgs/toolchains/arm-none-eabi-13-3.nix {};
    bootgen = callPackage ./pkgs/bootgen/bootgen.nix 
    {
      toolchain = aarch64-none-elf; 
    };

    # vms
    baremetal_1 = if selectedSetup.vm1 == null then null
    else callPackage ./pkgs/guest/baremetal_1-guest.nix 
      {
        toolchain = aarch64-none-elf;
        guest = selectedSetup.vm1;
        inherit artifacts;
        inherit platform;
      };

    baremetal_2 = if selectedSetup.vm2 == "linux" then null
    else callPackage ./pkgs/guest/baremetal_2-guest.nix 
      {
        toolchain = aarch64-none-elf;
        guest = selectedSetup.vm2;
        inherit artifacts;
        inherit platform;
      };

    linux = callPackage ./pkgs/guest/linux-guest.nix 
    { 
      toolchain = aarch64-none-elf; 
      inherit artifacts; 
      inherit platform; 
    };

    # bao
    bao = callPackage ./pkgs/bao/bao.nix
    {
      toolchain = aarch64-none-elf;
      vm1 = baremetal_1;
      vm2 = if selectedSetup.vm2 == "linux" then linux
      else baremetal_2;
      config = selectedSetup.baoConfig;
      inherit artifacts;
      inherit platform;
    };

    # rpu baremetal
    r5_baremetal = if !profiler then null
    else callPackage ./pkgs/rpu/r5_baremetal.nix
      {
        toolchain = arm-none-eabi;
        inherit artifacts;
        inherit platform;
      };

    # arm trusted firmware
    atf = callPackage ./pkgs/atf/atf.nix 
    { 
      toolchain = aarch64-none-elf; 
      inherit artifacts;
      inherit profiler;
    };

    # u-boot
    uboot = callPackage ./pkgs/u-boot/u-boot.nix
    {
      toolchain = aarch64-none-elf;
      inherit artifacts;
    };
    
    # fimware
    xilinx_firmware = callPackage ./pkgs/firmware/firmware.nix 
    { 
      inherit artifacts; 
      inherit platform;
    }; 

    # generate bif
    gen_sd = callPackage ./pkgs/gen_sd/gen_sd.nix 
    { 
      inherit artifacts; 
      inherit profiler;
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