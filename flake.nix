{
  description = "Cherrblyria's NixOS config";

  nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org"
      "https://freesmlauncher.cachix.org"
      "https://sonora.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "freesmlauncher.cachix.org-1:Jcp5Q9wiLL+EDv8Mh7c6L9xGk+lXr7/otpKxMOuBuDs="
      "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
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
      url = "github:noctalia-dev/umbriel/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    luciole = {
      url = "github:noctalia-dev/luciole/v1.3.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/v5.8.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter/v1.7.3";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbrielmod = {
      url = "github:dMopp/umbrielmod";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Music
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sonora.url = "github:sonorahq/sonora/stable";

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
          inputs.sonora.nixosModules.default

          ./home
          ./modules
          ./hardware-configuration.nix
        ];
      };
    };
}
