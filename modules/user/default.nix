{ ... }:

{
  imports = [
    ./git
    ./home
    ./secrets
    ./ssh
    ./xdg
    ./zsh
  ];

  programs.home-manager.enable = true;
}
