{pkgs, ...}:

{
	imports = [
		./home-manager.nix
	];

	environment.systemPackages = [pkgs.gallery-dl];
	home-manager.users.alyssa = {
		xdg.configFile."gallery-dl/config.json".source = ../dotfiles/gallery-dl/config.json;
	};
}
