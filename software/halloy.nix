{pkgs, ...}:

{
	imports = [
		./home-manager.nix
	];

	environment.systemPackages = [pkgs.halloy];
	home-manager.users.alyssa = {
		xdg.configFile."halloy/config.toml".source = ../dotfiles/halloy/config.toml;
	};
}
