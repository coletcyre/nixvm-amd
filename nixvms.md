```
nixvm/
  flake.nix                  # inputs: nixpkgs (nixos-26.05), maybe home-manager
  hosts/nixvm/
    default.nix              # imports modules, sets my.*.enable flags
    hardware-configuration.nix   # generated; don't hand-edit
  modules/
    hardware/
      guest.nix
        # import modulesPath + "/profiles/qemu-guest.nix"
        # services.qemuGuest.enable
        # boot.initrd.availableKernelModules: whatever your disk needs
        #   (virtio_scsi OR nvme, depending on the Proxmox choice)
        # boot.kernelPackages: latest (RDNA4 wants new kernel + mesa)
      gpu.nix
        # hardware.graphics.enable + enable32Bit (Steam needs 32-bit)
        # hardware.amdgpu.opencl.enable
        # services.xserver.videoDrivers / amdgpu in initrd (check need)
        # systemPackages: vulkan-tools, clinfo, rocmPackages.rocminfo,
        #   radeontop or nvtop (AMD build) for VRAM watching
    gaming/
      session.nix
        # my.gaming.enable gate
        # greetd/SDDM autologin -> gamescope-session
        # second session: a desktop (Plasma/Sway) for non-game stuff
        # programs.gamescope.enable
        # hardware.xpadneo or similar only if you use BT pads
        # security.rtkit / pipewire (audio is easy to forget in a VM)
      steam.nix
        # programs.steam.enable
        # .gamescopeSession.enable
        # .extraCompatPackages = [ proton-ge-bin ]   (replaces protonup-qt)
        # .remotePlay.openFirewall / .localNetworkGameTransfers.openFirewall
        # shader cache = Steam client setting, not a Nix option
        # env vars for Proton/Mesa go in environment.sessionVariables
      emulation.nix
        # retroarch + chosen cores (retroarch.withCores)
        # standalones: pcsx2, dolphin-emu, duckstation, ppsspp, xemu
        # ROM/BIOS paths: keep out of the Nix store (plain dirs on disk)
      sunshine.nix
        # services.sunshine: enable, autoStart, capSysAdmin, openFirewall
        # .settings and .applications (Big Picture, Desktop)
        # real monitor = KMS capture works; if the monitor sleeps/unplugs,
        #   capture can break -> dummy plug is the fallback
        # pairing PIN is done in the web UI (not declarative)
    llms/
      ollama.nix
        # my.llms.enable gate
        # services.ollama: enable, package (ROCm build), host, port,
        #   openFirewall, loadModels, environmentVariables
        # environmentVariables.OLLAMA_KEEP_ALIVE = short  (frees VRAM)
        # models dir: put on the bigger disk
      open-webui.nix
        # services.open-webui: enable, host, port, environment
        # environment.OLLAMA_BASE_URL -> http://127.0.0.1:11434
        # LAN bind + firewall port
      odysseus.nix
        # virtualisation.docker.enable (or podman)
        # image: ghcr.io/odysseus-dev/odysseus, UI port 7011
        # needs a .env (secrets): keep it OUT of git/the store
        # AUTH_ENABLED=true, LOCALHOST_BYPASS=false on LAN
        # first admin password: printed in container logs
```
