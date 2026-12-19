{inputs, ...}:

{
	imports = [ inputs.home-manager.nixosModules.home-manager ];

	home-manager = {
		useGlobalPkgs = true; # Use the same nixpkgs used by the rest of the system install, rather than a compartmentalized home-manager one
		useUserPackages = true; # Put Home Organizer packages into my user profile's package list rather than elsewhere
	};

	home-manager.users.alyssa = {
		# As with system.stateVersion, don't change this without notable good reason (or when moving to a new machine).
		home.stateVersion = "26.11";
	};
}
