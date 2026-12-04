{ pkgs, ... }:
{
  users.users."cherr" = {
    shell = pkgs.fish;
    isNormalUser = true;
    description = "cherr";
    extraGroups = [
      "input"
      "video"
      "wheel"
      "uinput"
      "dialout"
      "networkmanager"
    ];
    initialPassword = "password";
  };
  nix.settings.trusted-users = [ "cherr" ];
  security.sudo.extraConfig = "Defaults passwd_timeout=0";
}
