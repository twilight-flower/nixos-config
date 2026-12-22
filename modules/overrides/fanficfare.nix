{pkgs, inputs, ...}:

{
	# Overlay to use up-to-date fanficfare + its camoufox dependency
	nixpkgs.overlays = [
		(final: prev:
			let
				inherit (inputs) camoufox-nix;
				inherit (final.stdenv.hostPlatform) system;
				inherit (camoufox-nix.packages.${system}) camoufox-bin;
				cfPkgs = camoufox-nix.inputs.nixpkgs.legacyPackages.${system};
			in
			{
				fanficfare = cfPkgs.fanficfare.overridePythonAttrs (old: {
					version = "4.63.0-unstable-2026-11-10";
					src = final.fetchFromGitHub {
						owner = "JimmXinu";
						repo = "FanFicFare";
						rev = "639a1fefbd9fbd9c04b109715f9e360620fe9369";
						hash = "sha256-YF7Lq4kczw82xsdhqugSfbdS6EySaywX17MEmIo3mYE=";
					};
					propagatedBuildInputs = old.propagatedBuildInputs ++ [
						cfPkgs.python3Packages.apsw
						camoufox-bin.python-camoufox
					];
					makeWrapperArgs = [
						"--set-default"
						"CAMOUFOX_EXECUTABLE_PATH"
						(final.lib.getExe camoufox-bin)
					];
				});
			}
		)
	];
	services.flaresolverr.enable = true;
	environment.systemPackages = [pkgs.fanficfare];
	home-manager.users.alyssa = {
		xdg.configFile."fanficfare/personal.ini".source = ../../dotfiles/fanficfare/personal.ini;
	};
}
