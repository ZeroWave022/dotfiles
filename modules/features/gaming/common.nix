{ inputs, ... }:

{
  flake.modules.nixos.gaming = {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.gaming ];
  };

  flake.modules.homeManager.gaming = { pkgs, ... }: {
    home.packages = with pkgs; [ steam ];
  };
}
