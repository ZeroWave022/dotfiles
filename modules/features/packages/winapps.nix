{ inputs, ... }:

{
  flake.modules.nixos.winapps = { config, pkgs, ... }: {
    sops.secrets = {
      winapps-env = {
        sopsFile = inputs.secrets + /winapps.yaml;
        # Set owner explicitly so the file can be read when running the container
        owner = config.local.username;
        path = "/run/secrets/winapps.env";
      };
    };

    environment.systemPackages = with pkgs; [
      inputs.winapps.packages."${stdenv.hostPlatform.system}".winapps
      inputs.winapps.packages."${stdenv.hostPlatform.system}".winapps-launcher
    ];

    home-manager.sharedModules = [ inputs.self.modules.homeManager.winapps ];
  };

  flake.modules.homeManager.winapps = {
    home.file.".config/winapps/winapps.conf" = {
      source = inputs.self + /configs/winapps.conf;
    };

    home.file.".config/winapps/compose.yaml" = {
      source = inputs.self + /containers/windows/docker-compose.yml;
    };
  };
}
