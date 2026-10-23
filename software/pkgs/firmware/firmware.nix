{ stdenv
, artifacts
, platform
, dtc
}:

stdenv.mkDerivation rec {
    pname = "xilinx_firmware";
    version = "2022.1";

    # Download From -> https://xilinx-wiki.atlassian.net/wiki/spaces/A/pages/2347204609/2022.1+Release
    src = "${artifacts}/2022.1-${platform}-release.tar.gz";

    nativeBuildInputs = [ dtc ];

    installPhase = ''
        mkdir -p $out
        cp -r * $out

        # Patch the copied DTB in $out, not the original source.
        dtc -I dtb -O dts -o $out/system.dts $out/system.dtb

        # Disable GEM3 / ethernet@ff0e0000 so U-Boot does not probe the GEM used by R5 lwIP.
        sed -i '/ethernet@ff0e0000 {/,/};/ s/status = "okay";/status = "disabled";/' $out/system.dts

        # Remove U-Boot's default ethernet alias to GEM3.
        sed -i '/ethernet0 = "\/axi\/ethernet@ff0e0000";/d' $out/system.dts

        dtc -I dts -O dtb -o $out/system.dtb $out/system.dts
    '';
    
    dontBuild = true;
}


