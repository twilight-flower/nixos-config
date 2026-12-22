{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
		nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
		camoufox-nix.url = "github:maximoffua/camoufox-nix/3545103b593413600b7933538a75728c073472da"; # Think through trust questions of whether to drop the exact-commit-id implementation here
		home-manager = {
			url = "github:nix-community/home-manager/release-26.11";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		nixos-wsl = {
			url = "github:nix-community/NixOS-WSL/main";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { nixpkgs, ... }@inputs: {
		# There's room for more abstraction here, given how the patterns are repeating; it doesn't seem worth the bother with only two hosts, but might as more show up
		nixosConfigurations.alice = nixpkgs.lib.nixosSystem {
			specialArgs = { inherit inputs; };
			modules = [ ./hosts/alice ];
		};
		nixosConfigurations.soujuurou = nixpkgs.lib.nixosSystem {
			specialArgs = { inherit inputs; };
			modules = [ ./hosts/soujuurou ];
		};
	};
}
