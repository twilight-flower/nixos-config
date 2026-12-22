{inputs, ...}:

{
	imports = [ inputs.home-manager.nixosModules.home-manager ];

	# Note: when importing this, make sure to also set `home-manager.users.alyssa.home.StateVersion`, in per-machine config. (See `hosts/alice/default.nix` for an example.)

	home-manager = {
		useGlobalPkgs = true; # Use the same nixpkgs used by the rest of the system install, rather than a compartmentalized home-manager one
		useUserPackages = true; # Put Home Organizer packages into my user profile's package list rather than elsewhere
	};
}
