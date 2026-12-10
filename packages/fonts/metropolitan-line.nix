{
  stdenvNoCC,
  fetchzip,
  lib,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "metropolitan-line";
  version = "1.003";

  src = fetchzip {
    url = "https://github.com/cyrealtype/metropolitan-line/releases/download/v${finalAttrs.version}/metropolitan-line-v${finalAttrs.version}.zip";
    hash = "sha256-Z4qGwwlyV4dDmOiPCpMM0BmnJ91ekZ8eMK4Fb5hUCUQ=";
  };

  installPhase = ''
    mkdir -p $out/share/fonts/opentype

    install -Dm644 fonts/otf/MetropolitanLine-Regular.otf $out/share/fonts/opentype
  '';

  meta = {
    homepage = "https://github.com/cyrealtype/metropolitan-line";
    description = "An open source version of Edward Johnston's Timeless Typeface for London Underground of 1916";
    license = lib.licenses.ofl;
    maintainers = with lib.maintainers; [ ckgxrg ];
  };
})
