{ pkgs, inputs, ... }:

{
  imports = [
    ./fonts.nix
    inputs.nix4nvchad.homeManagerModules.default
  ];

  home.username = "jacobr";
  home.homeDirectory = "/home/jacobr";

  # home.file.".config/hypr/wallpapers/starryboat.git".source = ./starryboat.git;

  fonts.fontconfig.enable = true;
  gtk.iconTheme = {
    package = pkgs.papirus-icon-theme;
    name = "Papirus";
  };


  programs.nvchad = {
    enable = true;
  };

  programs.git.enable = true;

  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;  # on by default
  };
  
  home.stateVersion = "26.05";
}
