rec {
  waypaper = import ./waypaper.nix;
  cartridges = import ./cartridges.nix;
  euphonica = import ./euphonica.nix;

  all = [
    waypaper
    cartridges
    euphonica
  ];
}
