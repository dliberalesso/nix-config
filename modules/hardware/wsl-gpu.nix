{
  unify.modules.wsl-gpu.nixos = {
    wsl.useWindowsDriver = true;

    hardware.nvidia-container-toolkit = {
      enable = true;
      mount-nvidia-executables = false;
      suppressNvidiaDriverAssertion = true;
    };
  };
}
