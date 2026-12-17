{ ... }:

{
  flake.modules.nixos.desktop = {
    boot.loader.systemd-boot.xbootldrMountPoint = "/boot";
    boot.loader.efi.efiSysMountPoint = "/efi";

    boot.kernelParams = [ "pcie_aspm=off" ];
  };
}
