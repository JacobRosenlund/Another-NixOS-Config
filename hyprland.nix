{ config, lib, pkgs, inputs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  # services.greetd = {
  #   enable = true;
  #   settings = rec {
  #     initial_session = {
  #       command = "${pkgs.hyprland}/bin/start-hyprland";
	#       user = "jacobr";
  #     };
  #     default_session = initial_session;
  #   };
  # };
}
