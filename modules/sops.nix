{ config, ... }:
{
  sops = {
    defaultSopsFile = ../secrets/secrets.yaml;
    age.keyFile = "/var/lib/sops-nix/key.txt";
    secrets = {
      "nix_access_tokens" = {
        owner = "cherr";
        mode = "0440";
        group = config.users.groups.keys.name;
      };
    };
  };

  nix.extraOptions = ''
    !include ${config.sops.secrets.nix_access_tokens.path}
  '';
}
