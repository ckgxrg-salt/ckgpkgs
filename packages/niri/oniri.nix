{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "oniri";
  version = "1.3.11";

  src = fetchFromGitHub {
    owner = "Antiz96";
    repo = "oniri";
    tag = "v${finalAttrs.version}";
    hash = "sha256-cFyjLzpSJ5FqH5Y0j5jK1ajUJEs8Gm5dqzoDN0fEKaE=";
  };
  cargoHash = "sha256-ekE7PW5fXRS538qVxi97F+nbjBPQ+bmymYNMkB3hc10=";

  meta = {
    homepage = "https://github.com/Antiz96/oniri";
    description = "A tool that automatically maximizes the only window of a niri workspace (with optional tiling layout mode)";
    platforms = lib.platforms.linux;
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ ckgxrg ];
    mainProgram = "oniri";
  };
})
