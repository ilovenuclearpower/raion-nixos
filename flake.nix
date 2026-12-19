{
  description = "raion: terminal-only NixOS-WSL study environment (nvim + tmux)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # No nixpkgs follows here: nixvim pins its own tested nixpkgs for plugins.
    nixvim.url = "github:nix-community/nixvim/nixos-26.11";

    # Only used to derive a colour palette from the wallpaper for nvim/tmux/bat/btop.
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixos-wsl, home-manager, ... }@inputs: {
    # Named after networking.hostName so a bare `nixos-rebuild switch` picks it.
    nixosConfigurations.raion-wsl = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        nixos-wsl.nixosModules.default
        ./hosts/wsl.nix

        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "backup";
          home-manager.users.hik = import ./home.nix;
          home-manager.extraSpecialArgs = {
            inherit inputs;
            wallpaper = ./wallpapers/rainbowumbrella.png;
          };
          home-manager.sharedModules = [
            inputs.nixvim.homeModules.nixvim
            inputs.stylix.homeModules.stylix
          ];
        }
      ];
    };
  };
}
