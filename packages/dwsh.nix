{
  rustPlatform,
  fetchFromCodeberg,
  lib,
  pkg-config,
  pango,
  librsvg,
  gtk4,
  gtk4-layer-shell,
  aws-lc,
  scaleFactor ? 1.0,
  battery ? true,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "dwsh";
  version = "0.0.4";

  src = fetchFromCodeberg {
    owner = "ckgxrg";
    repo = "dwsh";
    tag = "v${finalAttrs.version}";
    hash = "sha256-XyZDmAt14sEoVnoYXQTLUySAxfKbzPhKPkjWDP0PPmo=";
  };
  cargoHash = "sha256-NzUfC6e5g6MypHdZLyjh4rVJCQmWjKnoA7bJD0hsUBY=";

  nativeBuildInputs = [
    pkg-config
  ];

  env.DWSH_SCALE_FACTOR = toString scaleFactor;

  buildFeatures = lib.optional battery "battery";

  buildInputs = [
    pango
    librsvg
    gtk4
    gtk4-layer-shell
    aws-lc
  ];

  meta = {
    description = "A desktop shell for my laptop";
    homepage = "https://codeberg.org/ckgxrg/dwsh";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ ckgxrg ];
  };
})
