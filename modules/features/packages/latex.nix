{ inputs, ... }:

{
  flake.modules.nixos.latex = {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.latex ];
  };

  flake.modules.homeManager.latex = { pkgs, ... }: {
    programs.texlive = {
      enable = true;
      extraPackages = tpkgs: { inherit (tpkgs) scheme-full; };
    };
  };
}
