{ inputs, ... }:

{
  flake.modules.nixos.dev = { pkgs, ... }: {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.dev ];
  };

  flake.modules.homeManager.dev = { pkgs, ... }: {
    home.packages = with pkgs; [
      claude-code
      maven
      nixfmt
      nodejs_24
      opencode
      pnpm
      postman
      temurin-bin-17
      vscode
      wezterm
    ];

    xdg.mimeApps.defaultApplications = {
      "application/x-ipynb+json" = "code.desktop";
    };
  };
}
