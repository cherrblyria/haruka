{
  description = "Cherrblyria's NixOS config";

  nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org"
      "https://freesmlauncher.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "freesmlauncher.cachix.org-1:Jcp5Q9wiLL+EDv8Mh7c6L9xGk+lXr7/otpKxMOuBuDs="
    ];
  };

  inputs = {
    # Nix
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Noctalia
    umbriel = {
      url = "github:noctalia-dev/umbriel/v1.0.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    umbrielmod = {
      url = "github:dMopp/umbrielmod";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    luciole = {
      url = "github:noctalia-dev/luciole/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/e5c771ee5f3956628a093ed2b9e2f89224aded33";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter/v1.7.2";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix"; # Secrets
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix"; # Moosic
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Minecraft
    freesmlauncher.url = "github:FreesmTeam/FreesmLauncher";
  };

  outputs =
    { nixpkgs, ... }@inputs:
    {
      nixosConfigurations.yozora = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };

        modules = [
          inputs.home-manager.nixosModules.home-manager

          inputs.umbriel.nixosModules.default
          inputs.luciole.nixosModules.default
          inputs.noctalia.nixosModules.default
          inputs.noctalia-greeter.nixosModules.default

          inputs.sops-nix.nixosModules.sops
          inputs.spicetify-nix.nixosModules.spicetify

          ./home
          ./modules
          ./hardware-configuration.nix
        ];
      };
    };
}
