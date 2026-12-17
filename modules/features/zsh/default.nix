{ inputs, ... }:

{
  flake.modules.nixos.zsh = { config, pkgs, ... }: {
    programs.zsh.enable = true;
    users.users.${config.local.username}.shell = pkgs.zsh;

    home-manager.sharedModules = [ inputs.self.modules.homeManager.zsh ];
  };

  flake.modules.homeManager.zsh = { osConfig, ... }: {
    programs.zsh = {
      enable = true;
      localVariables = {
        DEFAULT_USER = osConfig.local.username;
      };
      oh-my-zsh = {
        enable = true;
        theme = "agnoster";
      };
    };
  };
}
