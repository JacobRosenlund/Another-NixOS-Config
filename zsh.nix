{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };

  users.defaultUserShell = pkgs.zsh;
  programs.starship.enable = true;

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    flags = [ "--cmd cd" ];
  };
}

