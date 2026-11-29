# TODO

## imladris

- [ ] Slim down the closure. The first build fetched 1493 paths (891 MiB download, 14.7 GiB unpacked), pulling GUI packages (zed-editor, ffmpeg, gtk4, libadwaita, zenity, SDL) and clang into a terminal-only WSL host. Find which global `unify.home`/`unify.nixos` modules bring them in and move them behind `gui`.
- [ ] Fix Rex inside WSL. Opening a pane in the NixOS-WSL distro through Rex currently attaches to the Rex server running on Windows, not the one from `services.rex` in `imladris`. Make the Windows client reach the WSL server (local SSH on the mirrored network, or the server socket), decide whether the Windows Rex server should be installed at all, and keep the WSL VM alive while the server must persist (it holds the `.wslconfig` memory budget while running).
- [ ] Test GPU access inside Podman containers (CDI from `hardware.nvidia-container-toolkit`). `nvidia-smi` and the driver libraries work on the host since `ed13ed1` and `4e7be4b`, but containers are untested.
- [ ] Address the Home Manager warning: `programs.ssh` default values will be removed; set `programs.ssh.enableDefaultConfig = false` and move the defaults to `programs.ssh.settings."*"`.

## Windows (rivendell)

- [ ] Rename the Avell Windows computer from `winvendell` to `rivendell` (needs a reboot).
- [ ] Move the `winbaseline` scripts into `windows/` in this repo, with the vendored Win11Debloat files pinned by hash.
- [ ] The legacy "Windows Subsystem for Linux" optional component was enabled by the first bootstrap run; the Store WSL does not need it. Disable it if it causes trouble.
- [ ] Secure Boot is off in firmware (dual boot with `mithlond`) and BitLocker is off. Revisit both after retiring `mithlond`.

## Naming

- [ ] Write a design guide for the Tolkien naming scheme: machines are places, agents are characters, systems and applications are artifacts.
