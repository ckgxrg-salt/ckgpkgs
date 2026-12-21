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
  version = "0.0.3";

  src = fetchFromCodeberg {
    owner = "ckgxrg";
    repo = "dwsh";
    tag = "v${finalAttrs.version}";
    hash = "sha256-a2AiACd4nd2n55UGRHeQrBxdxHi+PC+24fovU4hcO2c=";
  };
  cargoHash = "sha256-knJOnMQQgdZN7NqpkkzL8L8FchFo5OoyH1Ikhq46NL4=";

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
