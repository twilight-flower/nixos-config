{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
		# nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager/release-26.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { nixpkgs, ... }@inputs: {
		nixosConfigurations.alice = nixpkgs.lib.nixosSystem {
			specialArgs = { inherit inputs; };
			modules = [ ./configuration.nix ];
		};
	};
}
