{ stdenv
, fetchFromGitHub
, toolchain
, platform
, artifacts
}:

stdenv.mkDerivation rec {
    pname = "r5-baremetal";
    version = "1.0.0";

    # src = fetchFromGitHub {
    #     owner = "bao-project";
    #     repo = "bao-baremetal-guest";
    #     rev = "4010db4ba5f71bae72d4ceaf4efa3219812c6b12"; # branch demo
    #     sha256 = "sha256-aiKraDtjv+n/cXtdYdNDKlbzOiBxYTDrMT8bdG9B9vU=";
    # };

    src = "${artifacts}/r5_baremetal";

    nativeBuildInputs = [ toolchain]; #build time dependencies

    unpackPhase = ''
       mkdir -p ./src
       cp -r ${src}/* ./src
       chmod -R u+rwX src
    '';

    buildPhase = ''
        cd ./src
        export CROSS_COMPILE=arm-none-eabi-
        make
    '';
    
    installPhase = ''
        mkdir -p $out
        cp ./r5_baremetal.elf $out
    '';

}


