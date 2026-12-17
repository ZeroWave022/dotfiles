{ ... }:

{
  flake.modules.nixos.boot = {
    boot.loader = {
      systemd-boot = {
        # Use the systemd-boot EFI boot loader.
        enable = true;
        configurationLimit = 10;
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
