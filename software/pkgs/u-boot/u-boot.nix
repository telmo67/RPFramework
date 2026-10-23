{ stdenv
, fetchFromGitHub
, toolchain
, bison
, flex
, openssl
, dtc
, artifacts
}:

stdenv.mkDerivation rec {
    pname = "u-boot";
    version = "2022.1";

    src = fetchFromGitHub {
        owner = "Xilinx";
        repo = "u-boot-xlnx";
        rev = "xilinx-v${version}"; 
        sha256 = "sha256-azqQe5gY7PNP+uBa1RLhY8EluUvnR+ToiLeCop2ue/A=";
    };

    patches = [
         "${artifacts}/u-boot-xlnx.patch"
    ];


    nativeBuildInputs = [ toolchain bison flex openssl dtc ];
    
    buildPhase = ''
        export CROSS_COMPILE=aarch64-none-elf-

        make xilinx_zynqmp_virt_defconfig

        make
    '';
    
    installPhase = ''
        mkdir -p $out/bin
        cp ./u-boot.bin $out/bin/
        cp ./u-boot.elf $out/bin/
    '';

}


