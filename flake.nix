{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
		nixos-wsl = {
			url = "github:nix-community/NixOS-WSL/main";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, nixos-wsl, ... }: {
		nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
			modules = [
				nixos-wsl.nixosModules.default
				./configuration.nix
			];
		};
	};
}
