{
  inputs,
  ...
}:
{
  unify.modules.rex.home = {
    imports = [ inputs.rex.homeManagerModules.default ];

    programs = {
      rex.enable = true;
      ssh.enable = true;
    };

    services.rex.enable = true;
  };
}
