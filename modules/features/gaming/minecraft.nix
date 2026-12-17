{ inputs, config, ... }:

{
  flake.modules.nixos.minecraft = {
    services.flatpak.packages = [ "com.mojang.Minecraft" ];
    home-manager.sharedModules = [ inputs.self.modules.homeManager.minecraft ];
  };

  flake.modules.homeManager.minecraft = { pkgs, ... }: {
    home.packages = [ pkgs.prismlauncher ];
  };
}
