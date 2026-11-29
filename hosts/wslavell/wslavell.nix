{
  config,
  ...
}:
let
  unifyModules = config.unify.modules;

  hostName = "wslavell";
in
{
  unify.hosts.nixos.${hostName} =
    {
      config,
      ...
    }:
    let
      inherit (config.user) username;
    in
    {
      modules = with unifyModules; [
        podman
        rex
        wsl
        wsl-gpu
      ];

      nixos.nixpkgs.hostPlatform.system = "x86_64-linux";

      users.${username} = { inherit (config) modules; };
    };
}
