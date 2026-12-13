{
  inputs,
  ...
}:
{
  unify.modules.rex = {
    nixos =
      {
        hostConfig,
        lib,
        ...
      }:
      {
        users.users.${hostConfig.user.username}.openssh.authorizedKeys.keys = lib.optional (
          hostConfig.signingKey != null
        ) hostConfig.signingKey;
      };

    home = {
      imports = [ inputs.rex.homeManagerModules.default ];

      programs = {
        rex.enable = true;
        ssh.enable = true;
      };

      services.rex.enable = true;
    };
  };
}
