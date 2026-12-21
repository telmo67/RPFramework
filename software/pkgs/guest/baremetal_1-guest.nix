{ stdenv
, fetchFromGitHub
, toolchain
, guest
, platform
, artifacts
}:

stdenv.mkDerivation rec {
    pname = "baremetal_1-guest";
    version = "1.0.0";

    src = "${artifacts}/baremetals/${guest}";

    nativeBuildInputs = [ toolchain]; #build time dependencies

    unpackPhase = ''
       mkdir -p ./src
       cp -r ${src}/* ./src
    '';

    buildPhase = ''
        cd ./src
        export ARCH=aarch64
        export CROSS_COMPILE=aarch64-none-elf-
        make PLATFORM=${platform} MEM_BASE=0x20000000 MEM_SIZE=0x08000000
    '';
    
    installPhase = ''
        mkdir -p $out
        cp ./build/${platform}/baremetal.asm $out/vm1.asm
        cp ./build/${platform}/baremetal.lst $out/vm1.lst
        cp ./build/${platform}/baremetal.bin $out/vm1.bin
    '';

}


