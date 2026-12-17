{ inputs, ... }:

{
  flake.modules.nixos.secrets =
    { config, ... }:

    let
      home = config.users.users.${config.local.username}.home;
    in
    {
      imports = [ inputs.sops-nix.nixosModules.sops ];

      sops.defaultSopsFile = inputs.secrets + /default.yaml;
      # This will automatically import SSH keys as age keys
      #sops.age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
      # This is using an age key that is expected to already be in the filesystem
      sops.age.keyFile = "${home}/.config/sops/age/keys.txt";
      # This will generate a new key if the key specified above does not exist
      sops.age.generateKey = false;
      # This is the actual specification of the secrets.

      home-manager.sharedModules = [ inputs.self.modules.homeManager.secrets ];
    };

  flake.modules.homeManager.secrets = { config, pkgs, ... }: {
    imports = [ inputs.sops-nix.homeManagerModules.sops ];

    home.packages = with pkgs; [ age ];

    sops.defaultSopsFile = inputs.secrets + /default.yaml;
    # This will automatically import SSH keys as age keys
    #sops.age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
    # This is using an age key that is expected to already be in the filesystem
    sops.age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    # This will generate a new key if the key specified above does not exist
    sops.age.generateKey = false;
    # Secrets are specified in sops.secrets by each module.
  };
}
