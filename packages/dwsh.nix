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
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "dwsh";
  version = "0.0.2";

  src = fetchFromCodeberg {
    owner = "ckgxrg";
    repo = "dwsh";
    # tag = "v${finalAttrs.version}";
    rev = "main";
    hash = "sha256-+Z0gIpwtc8M11zXzDdXahG5Vl44rfLOBFJn+bLW6re0=";
  };
  cargoHash = "sha256-knJOnMQQgdZN7NqpkkzL8L8FchFo5OoyH1Ikhq46NL4=";

  nativeBuildInputs = [
    pkg-config
  ];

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
