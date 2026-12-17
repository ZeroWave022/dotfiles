{ inputs, ... }:

let
  ssh-secret = {
    sopsFile = inputs.secrets + /ssh.yaml;
    mode = "0600";
  };
  hackerspace-secret = {
    sopsFile = inputs.secrets + /hackerspace.yaml;
  };
in
{
  flake.modules.nixos.ssh = {
    home-manager.sharedModules = [ inputs.self.modules.homeManager.ssh ];
  };

  flake.modules.homeManager.ssh = { config, pkgs, ... }: {
    sops.secrets = {
      id_git = ssh-secret // {
        path = "${config.home.homeDirectory}/.ssh/id_git";
      };
      id_git_ntnu = ssh-secret // {
        path = "${config.home.homeDirectory}/.ssh/id_git_ntnu";
      };
      id_thinkcentre = ssh-secret // {
        path = "${config.home.homeDirectory}/.ssh/id_thinkcentre";
      };
      id_hackerspace = ssh-secret // {
        path = "${config.home.homeDirectory}/.ssh/id_hackerspace";
      };
      gluteus-hostname = hackerspace-secret;
      gluteus-port = hackerspace-secret;
      phoenix-hostname = hackerspace-secret;
      phoenix-port = hackerspace-secret;
      noodlebar-hostname = hackerspace-secret;
      noodlebar-port = hackerspace-secret;
      dingseboms-hostname = hackerspace-secret;
      dingseboms-port = hackerspace-secret;
      duppeditt-hostname = hackerspace-secret;
      duppeditt-port = hackerspace-secret;
      meieri-hostname = hackerspace-secret;
      meieri-port = hackerspace-secret;
      netrunner-hostname = hackerspace-secret;
      netrunner-port = hackerspace-secret;
    };

    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "github.com" = {
          HostName = "github.com";
          IdentityFile = "~/.ssh/id_git";
          AddKeysToAgent = "yes";
        };
        "git.ntnu.no" = {
          HostName = "git.ntnu.no";
          IdentityFile = "~/.ssh/id_git_ntnu";
          AddKeysToAgent = "yes";
        };
        "thinkcentre" = {
          HostName = "10.0.0.22";
          User = "martin";
          IdentityFile = "~/.ssh/id_thinkcentre";
          LocalForward = [
            {
              bind.port = 2233;
              host.address = "127.0.0.1";
              host.port = 2233;
            }
          ];
          AddKeysToAgent = "yes";
        };
        "gluteus" = {
          HostName = "SOPS_PLACEHOLDER_gluteus-hostname";
          Port = "SOPS_PLACEHOLDER_gluteus-port";
          User = "hackerspace";
          IdentityFile = "~/.ssh/id_hackerspace";
          AddKeysToAgent = "yes";
        };
        "phoenix" = {
          HostName = "SOPS_PLACEHOLDER_phoenix-hostname";
          Port = "SOPS_PLACEHOLDER_phoenix-port";
          User = "hackerspace";
          IdentityFile = "~/.ssh/id_hackerspace";
          AddKeysToAgent = "yes";
        };
        "noodlebar" = {
          HostName = "SOPS_PLACEHOLDER_noodlebar-hostname";
          Port = "SOPS_PLACEHOLDER_noodlebar-port";
          User = "hackerspace";
          IdentityFile = "~/.ssh/id_hackerspace";
          AddKeysToAgent = "yes";
        };
        "dingseboms" = {
          HostName = "SOPS_PLACEHOLDER_dingseboms-hostname";
          Port = "SOPS_PLACEHOLDER_dingseboms-port";
          User = "hackerspace";
          IdentityFile = "~/.ssh/id_hackerspace";
          AddKeysToAgent = "yes";
        };
        "duppeditt" = {
          HostName = "SOPS_PLACEHOLDER_duppeditt-hostname";
          Port = "SOPS_PLACEHOLDER_duppeditt-port";
          User = "hackerspace";
          IdentityFile = "~/.ssh/id_hackerspace";
          AddKeysToAgent = "yes";
        };
        "meieri" = {
          HostName = "SOPS_PLACEHOLDER_meieri-hostname";
          Port = "SOPS_PLACEHOLDER_meieri-port";
          User = "hackerspace";
          IdentityFile = "~/.ssh/id_hackerspace";
          AddKeysToAgent = "yes";
        };
        "netrunner" = {
          HostName = "SOPS_PLACEHOLDER_netrunner-hostname";
          Port = "SOPS_PLACEHOLDER_netrunner-port";
          User = "hackerspace";
          IdentityFile = "~/.ssh/id_hackerspace";
          AddKeysToAgent = "yes";
        };
      };
    };

    home.file.".ssh/config".force = true;

    systemd.user.services.replace-ssh-secrets = {
      Unit = {
        Description = "Replace SSH config placeholders with sops secrets";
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
        ReadWritePaths = [ "${config.home.homeDirectory}/.ssh" ];
        ExecStart = pkgs.writeShellScript "replace-ssh-secrets" ''
          SSH_CONFIG="${config.home.homeDirectory}/.ssh/config"
          if [ ! -f "$SSH_CONFIG" ]; then
            exit 0
          fi

          replacements=""
          for secret_path in \
            "${config.sops.secrets.gluteus-hostname.path}" "${config.sops.secrets.gluteus-port.path}" \
            "${config.sops.secrets.phoenix-hostname.path}" "${config.sops.secrets.phoenix-port.path}" \
            "${config.sops.secrets.noodlebar-hostname.path}" "${config.sops.secrets.noodlebar-port.path}" \
            "${config.sops.secrets.dingseboms-hostname.path}" "${config.sops.secrets.dingseboms-port.path}" \
            "${config.sops.secrets.duppeditt-hostname.path}" "${config.sops.secrets.duppeditt-port.path}" \
            "${config.sops.secrets.meieri-hostname.path}" "${config.sops.secrets.meieri-port.path}" \
            "${config.sops.secrets.netrunner-hostname.path}" "${config.sops.secrets.netrunner-port.path}"; do

            placeholder="SOPS_PLACEHOLDER_$(basename "$secret_path")"
            if [ -f "$secret_path" ]; then
              value=$(cat "$secret_path")
            else
              value=""
            fi
            replacements+="s|$placeholder|$value|g;"
          done

          sed -i "$replacements" "$SSH_CONFIG"
        '';
      };
    };
  };
}
