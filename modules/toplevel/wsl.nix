{
  inputs,
  ...
}:
{
  unify.modules.wsl.nixos =
    {
      config,
      hostConfig,
      lib,
      ...
    }:
    {
      imports = [
        inputs.nixos-wsl.nixosModules.wsl
      ];

      hardware.graphics.enable = lib.mkForce config.wsl.useWindowsDriver;

      users.users.${hostConfig.user.username}.linger = true;

      wsl = {
        enable = true;
        defaultUser = hostConfig.user.username;
        startMenuLaunchers = false;

        ssh-agent.enable = true;

        wslConf = {
          automount.root = "/mnt";
          interop.appendWindowsPath = false;
          network.hostname = hostConfig.name;
        };
      };
    };

  # unify.modules.wsl.home =
  #   {
  #     config,
  #     lib,
  #     pkgs,
  #     ...
  #   }:
  #   let
  #     # Copy only the patched script so WSL hosts don't retain the wezterm GUI closure.
  #     shellIntegration = pkgs.runCommand "wezterm-shell-integration" { } ''
  #       install -Dm644 ${pkgs.wezterm}/etc/profile.d/wezterm.sh -t $out/etc/profile.d
  #     '';
  #   in
  #   {
  #     programs.zsh.initContent = lib.mkIf config.programs.zsh.enable ''
  #       source "${shellIntegration}/etc/profile.d/wezterm.sh"
  #     '';
  #   };
}
