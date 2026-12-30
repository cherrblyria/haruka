{
  description = "Cherrblyria's NixOS config";

  inputs = {
    # Nix
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix.url = "github:Mic92/sops-nix";

    # Manic Systems
    ncro.url = "github:manic-systems/ncro";

    # Noctalia
    umbriel.url = "github:noctalia-dev/umbriel/v1.1.0";
    luciole.url = "github:noctalia-dev/luciole/v1.3.0";
    noctalia.url = "github:noctalia-dev/noctalia/v5.8.0";
    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter/v1.7.3";

    umbrielmod.url = "github:dMopp/umbrielmod";

    # Music
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    sonora.url = "github:sonorahq/sonora/stable";

    # Minecraft
    freesmlauncher.url = "github:fractal-l/freesmlauncher-nix";
  };

  outputs =
    { nixpkgs, ... }@inputs:
    {
      nixosConfigurations.yozora = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };

        modules = [
          inputs.home-manager.nixosModules.home-manager
          inputs.ncro.nixosModules.default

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
