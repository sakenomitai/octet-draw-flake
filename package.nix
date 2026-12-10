{
  lib,
  stdenvNoCC,
  fetchurl,
  dpkg,
  autoPatchelfHook,
  wrapGAppsHook3,
  glib,
  glib-networking,
  gtk3,
  cairo,
  gdk-pixbuf,
  dbus,
  libsoup_3,
  webkitgtk_4_1,
  libgcc,
  gst_all_1,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "octet-draw";
  version = "1.1.4"; # bumped by ./update.sh

  src = fetchurl {
    url = "https://github.com/SamChemMan/Octet-Draw/releases/download/v${finalAttrs.version}/Octet.Draw_${finalAttrs.version}_amd64.deb";
    hash = "sha256-YuX72UFY8ztF8lNsKkkBL0UAPIsh++mmlHip2DyFls8="; # bumped by ./update.sh
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    wrapGAppsHook3
  ];

  buildInputs = [
    glib
    glib-networking # TLS for the webview
    gtk3
    cairo
    gdk-pixbuf
    dbus
    libsoup_3
    webkitgtk_4_1
    libgcc.lib
    # Media support for WebKitGTK
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
  ];

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb -x $src .
    runHook postUnpack
  '';

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -r usr/* $out/

    mv "$out/share/applications/Octet Draw.desktop" $out/share/applications/octet-draw.desktop

    runHook postInstall
  '';

  meta = {
    description = "Free, open-source chemical drawing that opens and saves ChemDraw files";
    homepage = "https://github.com/SamChemMan/Octet-Draw";
    changelog = "https://github.com/SamChemMan/Octet-Draw/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.asl20;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "octet";
  };
})
