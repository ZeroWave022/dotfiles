{ ... }:

{
  flake.modules.nixos.fonts = { pkgs, ... }: {
    fonts.enableDefaultPackages = false;

    fonts.packages = with pkgs; [
      # Default packages without gyre-fonts
      dejavu_fonts
      freefont_ttf
      liberation_ttf
      unifont
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji

      # Additional fonts
      caladea
      carlito
      gelasio
      inter
      lato
      noto-fonts
      open-sans
      roboto
    ];
  };
}
