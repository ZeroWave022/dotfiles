{ inputs, ... }:

{
  flake.modules.nixos.graphics = {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.graphics ];
  };

  flake.modules.homeManager.graphics = { pkgs, ... }: {
    home.packages = with pkgs; [
      # 3D modeling and printing, image editing
      # bambu-studio
      kdePackages.kolourpaint
      inkscape
      prusa-slicer
    ];
  };
}
