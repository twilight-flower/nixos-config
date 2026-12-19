{...}:

let
	# Needs to be bumped every time the system channel is bumped. To bump, run an updated equivalent of `git ls-remote https://github.com/nix-community/home-manager refs/heads/release-26.11` and copy in the new ref and rev from there.
	home-manager = fetchGit {
		url = "https://github.com/nix-community/home-manager";
		ref = "release-26.11";
		rev = "9119e111003c5f7bacaf5c51e554f93d8c32f1f1";
	};
in
{
	imports = [
		(import "${home-manager}/nixos")
	];

	home-manager = {
		useGlobalPkgs = true; # Use the same nixpkgs used by the rest of the system install, rather than a compartmentalized home-manager one
		useUserPackages = true; # Put Home Organizer packages into my user profile's package list rather than elsewhere
	};

	home-manager.users.alyssa = {
		# As with system.stateVersion, don't change this without notable good reason (or when moving to a new machine).
		home.stateVersion = "26.11";
	};
}
