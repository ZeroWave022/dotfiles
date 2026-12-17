{ inputs, ... }:

{
  flake.modules.nixos.home-manager = { config, ... }: {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.${config.local.username} = { };
      sharedModules = [
        inputs.self.modules.homeManager.home-manager
      ];
    };
  };

  flake.modules.homeManager.home-manager =
    { osConfig, ... }:

    let
      home = osConfig.users.users.${osConfig.local.username}.home;
    in
    {
      home.username = osConfig.local.username;
      home.homeDirectory = home;
      programs.home-manager.enable = true;

      xdg.mimeApps.enable = true;
      xdg.configFile."mimeapps.list".force = true;
    };
}
