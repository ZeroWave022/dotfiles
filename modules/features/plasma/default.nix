{ inputs, ... }:

{
  flake.modules.nixos.plasma = {
    # Enable the X11 windowing system.
    services.xserver.enable = true;

    # Enable the KDE Plasma Desktop Environment.
    services.displayManager.sddm.enable = true;
    services.desktopManager.plasma6.enable = true;

    home-manager.sharedModules = [ inputs.self.modules.homeManager.plasma ];
  };

  flake.modules.homeManager.plasma = { pkgs, ... }: {
    imports = [
      inputs.plasma-manager.homeModules.plasma-manager
    ];

    programs.plasma = {
      enable = true;

      # Uncomment and switch to new configuration in order to force-apply plasma-manager config.
      # Leaving it on true makes the widgets empty on first login, so it is set to false.
      # overrideConfig = true;

      workspace = {
        lookAndFeel = "org.kde.breezedark.desktop";
        theme = "breeze-dark";
        wallpaper = "${pkgs.kdePackages.plasma-workspace-wallpapers}/share/wallpapers/Nexus/contents/images_dark/5120x2880.png";
      };

      kscreenlocker.appearance.wallpaper = "${pkgs.kdePackages.plasma-workspace-wallpapers}/share/wallpapers/ScarletTree/contents/images_dark/5120x2880.png";

      panels = [
        {
          alignment = "left";
          floating = true;
          height = 46;
          hiding = "normalpanel";
          location = "bottom";
          opacity = "adaptive";

          widgets = [
            "org.kde.plasma.kickoff"
            "org.kde.plasma.pager"
            {
              iconTasks = {
                launchers = [
                  "applications:systemsettings.desktop"
                  "applications:org.kde.dolphin.desktop"
                  "applications:org.wezfurlong.wezterm.desktop"
                  "applications:code.desktop"
                  "applications:md.obsidian.Obsidian.desktop"
                  "applications:spotify.desktop"
                  "applications:firefox.desktop"
                ];
              };
            }
            "org.kde.plasma.marginsseparator"
            "org.kde.plasma.systemtray"
            "org.kde.plasma.digitalclock"
            "org.kde.plasma.showdesktop"
          ];
        }
      ];

      configFile = {
        # No audio feedback when changing volume
        plasmaparc.General.AudioFeedback = false;
      };
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "text/plain" = "org.kde.kwrite.desktop";
      };
    };
  };
}
