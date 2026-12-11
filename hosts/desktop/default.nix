{ inputs, config, ... }:

{
  imports = [
    ./hardware-configuration.nix
    inputs.self.nixosModules.flatpak
    inputs.self.nixosModules.gaming.minecraft
    inputs.self.nixosModules.packages.dev
    inputs.self.nixosModules.packages.postgres
    inputs.self.nixosModules.packages.python
    inputs.self.nixosModules.packages.winapps
    inputs.self.nixosModules.virtualisation.virtualbox
  ];

  home-manager.users.${config.local.username}.imports = [
    inputs.self.homeManagerModules.desktop
    inputs.self.homeManagerModules.packages
    inputs.self.homeManagerModules.programs
    inputs.self.homeManagerModules.winapps
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.xbootldrMountPoint = "/boot";

  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/efi";

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?
}
