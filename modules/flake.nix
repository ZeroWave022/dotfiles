{ inputs, ... }:

{
  imports = [ inputs.flake-parts.flakeModules.modules ];

  systems = [ "x86_64-linux" ];

  flake.overlays.default = final: prev: {
    synaTudor = final.callPackage ../pkgs/synaTudor { };
  };
}
