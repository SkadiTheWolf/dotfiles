{
  lib,
  stdenvNoCC,
  makeWrapper,
  jdk25,
}:
stdenvNoCC.mkDerivation {
  pname = "knuddels";
  version = "1.0.0";

  src = ../assets/knuddels/kjupdate.jar;

  nativeBuildInputs = [makeWrapper];

  dontUnpack = true;

  installPhase = ''
        mkdir -p $out/share/knuddels
        cp $src $out/share/knuddels/kjupdate.jar

        mkdir -p $out/bin
        makeWrapper ${jdk25}/bin/java $out/bin/knuddels \
          --add-flags "-jar $out/share/knuddels/kjupdate.jar"

        mkdir -p $out/share/applications

        cat > $out/share/applications/knuddels.desktop << EOF
    [Desktop Entry]
    Name=Knuddels
    Exec=knuddels
    Terminal=false
    Type=Application
    Categories=Social;Chat;
    Icon=../assets/knuddels/icon128.png
    EOF
  '';

  meta = with lib; {
    description = "Knuddels Chat";
    platforms = platforms.linux;
  };
}
