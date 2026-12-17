{ inputs, ... }:

let
  git-secret = {
    sopsFile = inputs.secrets + /git.yaml;
    mode = "0600";
  };
in
{
  flake.modules.nixos.git = {
    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    home-manager.sharedModules = [ inputs.self.modules.homeManager.git ];
  };

  flake.modules.homeManager.git = { config, pkgs, ... }: {
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "ZeroWave022";
          email = "36341766+ZeroWave022@users.noreply.github.com";
          signingkey = "856CEB5E83C18A0E";
        };
        commit = {
          gpgsign = true;
        };
        tag = {
          gpgSign = true;
        };
      };
    };

    sops.secrets = {
      git-gpg = git-secret;
      git-gpg-pass = git-secret;
    };

    systemd.user.services.add-gpg-key = {
      Unit = {
        Description = "Add GPG key from sops";
        After = [ "sops-nix.service" ];
        Wants = [ "sops-nix.service" ];
      };

      Install = {
        WantedBy = [ "default.target" ];
      };

      Service = {
        Type = "oneshot";
        ProtectSystem = "strict";
        ProtectHome = false;
        NoNewPrivileges = true;
        ReadWritePaths = [ "${config.home.homeDirectory}/.gnupg" ];
        ExecStart = "${pkgs.gnupg}/bin/gpg --batch --passphrase-file ${config.sops.secrets.git-gpg-pass.path} --import ${config.sops.secrets.git-gpg.path}";
      };
    };
  };
}
