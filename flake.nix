{
  description = "NixVM For Gaming and Local LLM Servers, AMD GPU focused";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    # production apps
    blender-bin.url = "github:edolstra/nix-warez?dir=blender";

    # home-manager = {
    #   url = "github:nix-community/home-manager/release-26.05";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };
  outputs = { self, nixpkgs, nixpkgs-unstable, ... }@inputs:
    let
     system = "x86_64-linux"; 

     pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config = {
          allowUnfree = true;
        };
     };

      ollamaLatestOverlay = final: prev: {
        ollama-vulkan = prev.ollama.override {
          vulkan = true;
          rocmmath = true;
        };
      };

    in {
      nixosConfigurations.NixVMAMD = nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = { inherit inputs pkgs-unstable; };

        modules = [
          # home-manager.nixosModules.home-manager

          ({ pkgs, ... }: {
            nixpkgs.overlays = [ ollamaLatestOverlay ];

            # home-manager = {
            #   useGlobalPkgs = true;
            #   useUserPackages = true;
            #     extraSpecialArgs = {
            #       inherit inputs;
            #       inherit pkgs-unstable;
            #     };
            #   users.user = import ./home;
            # };
          })
          ./configuration.nix
        ];
      };
    };
}
