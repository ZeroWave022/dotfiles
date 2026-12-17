{ ... }:

{
  flake.modules.nixos.sensors = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # Utilities
      lm_sensors
    ];
  };
}
