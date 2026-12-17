{ lib, ... }:

{
  flake.modules.nixos.local = {
    options.local.username = lib.mkOption {
      type = lib.types.str;
      description = "Primary username";
    };
  };
}
