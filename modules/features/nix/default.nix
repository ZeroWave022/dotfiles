{ ... }:

{
  flake.modules.nixos.nix = { config, ... }: {
    nix = {
      settings = {
        auto-optimise-store = true;

        trusted-users = [
          "root"
          config.local.username
        ];

        experimental-features = [
          "nix-command"
          "flakes"
        ];
      };

      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 30d";
      };
    };

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;
  };
}
