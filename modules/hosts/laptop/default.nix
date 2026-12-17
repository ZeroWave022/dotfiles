{ inputs, config, ... }:

{
  # Will also include custom configs for this machine in this directory by merging.
  flake.modules.nixos.laptop = { config, ... }: {
    networking.hostName = "laptop";
    local.username = "martin";
    nixpkgs.overlays = [ inputs.self.overlays.default ];

    # Additional home-manager custom modules for this host, set in this directory.
    home-manager.sharedModules = [ inputs.self.modules.homeManager.laptop ];

    local.python = {
      extraPackages =
        python-pkgs: with python-pkgs; [
          gymnasium
          imageio
          jupyter
          keras
          matplotlib
          numpy
          pandas
          pydot
          scikit-learn
          shap
          torch
        ];
    };

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "26.05"; # Did you read the comment?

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

  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
    modules = with config.flake.modules.nixos; [
      ./_hardware-configuration.nix
      laptop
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
