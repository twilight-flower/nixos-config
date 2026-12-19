{pkgs, ...}:

{
	imports = [
		./home-manager.nix
	];

	services.flaresolverr.enable = true;
	environment.systemPackages = [pkgs.fanficfare];
	home-manager.users.alyssa = {
		xdg.configFile."fanficfare/personal.ini".source = ../dotfiles/fanficfare/personal.ini;
	};
}
