{ inputs, ... }:

{
  flake.modules.nixos.spicetify = {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.spicetify ];
  };

  flake.modules.homeManager.spicetify =
    { pkgs, ... }:

    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.system};
    in
    {
      imports = [
        inputs.spicetify-nix.homeManagerModules.spicetify
      ];

      programs.spicetify = {
        enable = true;
        enabledExtensions = with spicePkgs.extensions; [
          adblock
        ];
      };
    };
}
