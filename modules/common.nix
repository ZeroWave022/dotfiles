{ config, ... }:

{
  flake.modules.nixos.common = {
    imports = [
      config.flake.modules.nixos.audio
      config.flake.modules.nixos.bluetooth
      config.flake.modules.nixos.boot
      config.flake.modules.nixos.git
      config.flake.modules.nixos.home-manager
      config.flake.modules.nixos.i18n
      config.flake.modules.nixos.keyboard
      config.flake.modules.nixos.local
      config.flake.modules.nixos.networking
      config.flake.modules.nixos.nix
      config.flake.modules.nixos.sensors
      config.flake.modules.nixos.secrets
      config.flake.modules.nixos.ssh
      config.flake.modules.nixos.syncthing
      config.flake.modules.nixos.users
      config.flake.modules.nixos.docker
      config.flake.modules.nixos.zsh
    ];

    programs = {
      nix-ld.enable = true;
    };
  };
}
