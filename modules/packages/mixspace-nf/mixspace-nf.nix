{
  perSystem =
    { pkgs, ... }:
    let
      mixspace-nf = pkgs.callPackage ./_mixspace-nf.nix { };
    in
    {
      overlayAttrs = { inherit mixspace-nf; };
      packages = { inherit mixspace-nf; };
    };
}
