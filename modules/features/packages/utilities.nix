{ inputs, ... }:

{
  flake.modules.nixos.utilities = { config, ... }: {
    programs.wireshark.enable = true;
    users.users.${config.local.username}.extraGroups = [ "wireshark" ];

    home-manager.sharedModules = [ inputs.self.modules.homeManager.utilities ];
  };

  flake.modules.homeManager.utilities = { pkgs, ... }: {
    home.packages = with pkgs; [
      burpsuite
      camunda-modeler
      fastfetch
      filezilla
      kdePackages.kamoso
      kdePackages.kcalc
      kdePackages.skanpage
      proton-vpn
      qbittorrent
      vlc
      wireshark
    ];
  };
}
