{ inputs, config, ... }:

{
  # Will also include custom configs for this machine in this directory by merging.
  flake.modules.nixos.desktop = { config, ... }: {
    networking.hostName = "desktop";
    local.username = "martin";
    nixpkgs.overlays = [ inputs.self.overlays.default ];

    # Additional home-manager custom modules for this host, set in this directory.
    home-manager.sharedModules = [ inputs.self.modules.homeManager.desktop ];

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

    # This value determines the Home Manager release that your
    # configuration is compatible with. This helps avoid breakage
    # when a new Home Manager release introduces backwards
    # incompatible changes.
    #
    # You can update Home Manager without changing this value. See
    # the Home Manager release notes for a list of state version
    # changes in each release.
    home-manager.users.${config.local.username}.home.stateVersion = "26.05";
  };

  flake.nixosConfigurations.desktop = inputs.nixpkgs.lib.nixosSystem {
    modules = with config.flake.modules.nixos; [
      ./_hardware-configuration.nix
      desktop
      common
      browsers
      flatpak
      fonts
      gaming
      minecraft
      dev
      graphics
      latex
      office
      postgres
      python
      social
      spicetify
      utilities
      winapps
      plasma
      printing
      virtualbox
    ];
  };
}
