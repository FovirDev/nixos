{ inputs, ... }: {
  system.stateVersion = "26.11";

  imports =
    let
      username = "fovir";
    in
    [
      (import ../../modules/optional/desktop/sway { inherit username; })
      (import ./modules { inherit username; })
      ../../modules/optional/boot-loader/systemd-boot.nix
      ../../modules/optional/kernels/xanmod.nix
      ../../modules/optional/virtualisation/podman.nix
      ../../modules/optional/virtualisation/qemu.nix
      ../../modules/optional/virtualisation/virtualbox.nix
      ../../modules/shared
      ./values/hardware-configuration.nix
      inputs.home-manager.nixosModules.home-manager
    ];

  boot = {
    kernel.sysctl."net.ipv4.ip_unprivileged_port_start" = 443;
    kernelModules = [ "amdgpu" ];
    kernelParams = [
      "amdgpu"
      "resume_offset=0"
    ];
    resumeDevice = "/dev/nvme0n1";
    supportedFilesystems = [ "ntfs" ];
  };
  disko.devices.disk.main.device = "/dev/disk/by-path/pci-0000:05:00.0-nvme-1";
  networking = import ./values/networking.nix;
  programs.zsh.enable = true;
}
