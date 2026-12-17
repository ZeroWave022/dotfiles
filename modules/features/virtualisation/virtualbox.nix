{ ... }:

{
  flake.modules.nixos.virtualbox = { config, ... }: {
    virtualisation.virtualbox.host.enable = true;

    users.users.${config.local.username}.extraGroups = [
      "vboxusers"
    ];
  };
}
