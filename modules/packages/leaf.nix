{
  perSystem =
    {
      inputs',
      ...
    }:
    let
      inherit (inputs'.leaf.packages) leaf;
    in
    {
      overlayAttrs = { inherit leaf; };

      packages = { inherit leaf; };
    };

  unify.home =
    {
      pkgs,
      ...
    }:
    {
      home.packages = [ pkgs.leaf ];
    };
}
