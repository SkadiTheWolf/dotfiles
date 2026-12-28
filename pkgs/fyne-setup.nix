{
  stdenv,
  fetchzip,
  libGL,
  autoPatchelfHook,
}:
stdenv.mkDerivation {
  pname = "fyne-setup";
  version = "1.0.0";

  src = fetchzip {
    url = "https://geoffrey-artefacts.fynelabs.com/github/andydotxyz/fyne-io/setup/latest/linux-amd64/Fyne%20Setup-linux-amd64-f867088.tar.xz";
    sha256 = "sha256-fIHoiLXqbaH95BKQf3nty5xyvhwCcth+XelwoOl5RMc=";
    stripRoot = false;
  };

  nativeBuildInputs = [autoPatchelfHook];
  buildInputs = [libGL stdenv.cc.cc.lib];

  makeFlags = [
    "DESTDIR=$(out)"
    "PREFIX=$(out)/local"
    "USER_LIB_PATH=$(out)/lib"
  ];
}
