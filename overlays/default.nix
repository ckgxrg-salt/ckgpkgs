rec {
  waypaper = import ./waypaper.nix;
  cartridges = import ./cartridges.nix;
  deepcool-digital-linux = import ./deepcool-digital-linux.nix;

  all = [
    waypaper
    cartridges
    deepcool-digital-linux
  ];
}
