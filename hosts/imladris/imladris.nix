{
  config,
  ...
}:
let
  unifyModules = config.unify.modules;

  hostName = "imladris";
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

      signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJhXhuz4MeC3B8SpN0aF/wBp/dNjj0Nlla27exsu9hxS dli50@imladris";

      nixos.nixpkgs.hostPlatform.system = "x86_64-linux";

      users.${username} = { inherit (config) modules; };
    };
}
