{ inputs, ... }:

{
  flake.modules.nixos.browsers = {
    programs = {
      firefox.enable = true;
      google-chrome.enable = true;
    };

    home-manager.sharedModules = [ inputs.self.modules.homeManager.browsers ];
  };

  flake.modules.homeManager.browsers = { pkgs, ... }: {
    xdg.mimeApps.defaultApplications = {
      "application/pdf" = "firefox.desktop";
      "text/html" = "firefox.desktop";
      "application/xhtml+xml" = "firefox.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
      "x-scheme-handler/about" = "firefox.desktop";
      "x-scheme-handler/unknown" = "firefox.desktop";
    };
  };
}
