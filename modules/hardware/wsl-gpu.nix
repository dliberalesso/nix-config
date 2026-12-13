{
  unify.modules.wsl-gpu.nixos =
    { config, ... }:
    {
      wsl.useWindowsDriver = true;

      programs.nix-ld.libraries = [ config.wsl.wslLib ];

      hardware.nvidia-container-toolkit = {
        enable = true;
        mount-nvidia-executables = false;
        suppressNvidiaDriverAssertion = true;
      };
    };
}
