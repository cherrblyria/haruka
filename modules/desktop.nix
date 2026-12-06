{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    wl-clipboard # Clipboard
    mizuki-psekai-cursor # Cursor
    inputs.umbrielmod.packages.${pkgs.stdenv.hostPlatform.system}.default # Umbriel GUI Setting
  ];

  programs = {
    umbriel.enable = true; # Window Manager
    gpu-screen-recorder.enable = true; # Sreen Recorder

    # Noctalia
    noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
  };

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  # Noctalia Greeter
  services.displayManager.noctalia-greeter = {
    enable = true;
    greeter-args = "";
    passwordless-sync-users = [ "cherr" ];
    settings = {
      cursor = {
        theme = "mizuki-psekai-cursor";
        size = 32;
      };
      keyboard.layout = "us";
    };
  };
}
