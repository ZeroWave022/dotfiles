{ inputs, ... }:

{
  flake.modules.nixos.social = {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.social ];
  };

  flake.modules.homeManager.social = { pkgs, ... }: {
    home.packages = with pkgs; [
      discord
      slack
    ];
  };
}
