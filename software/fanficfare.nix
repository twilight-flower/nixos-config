{pkgs, ...}:

{
	imports = [
		./nix-maid.nix
	];

	services.flaresolverr.enable = true;
	environment.systemPackages = [pkgs.fanficfare];
	users.users.alyssa.maid = {
		file.xdg_config."fanficfare/personal.ini".source = ../dotfiles/fanficfare/personal.ini;
	};
}
