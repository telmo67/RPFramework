{ stdenv
, fetchFromGitHub
, toolchain
, platform
, artifacts
}:

stdenv.mkDerivation rec {
    pname = "baremetal_2-guest";
    version = "1.0.0";

    # src = fetchFromGitHub {
    #     owner = "bao-project";
    #     repo = "bao-baremetal-guest";
    #     rev = "4010db4ba5f71bae72d4ceaf4efa3219812c6b12"; # branch demo
    #     sha256 = "sha256-aiKraDtjv+n/cXtdYdNDKlbzOiBxYTDrMT8bdG9B9vU=";
    # };

    src = "${artifacts}/baremetal_2";

    nativeBuildInputs = [ toolchain]; #build time dependencies

    dontUnpack = true;
    dontBuild = true;
    
    installPhase = ''
        mkdir -p $out
        cp ${src}/baremetal.asm $out/baremetal2.asm
        cp ${src}/baremetal.lst $out/baremetal2.lst
        cp ${src}/baremetal.bin $out/baremetal2.bin
    '';

}


