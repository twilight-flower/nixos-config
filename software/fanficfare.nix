{pkgs, ...}:

{
	imports = [
		./nix-maid.nix
	];

	environment.systemPackages = [pkgs.fanficfare];
	users.users.alyssa.maid = {
		file.xdg_config."fanficfare/personal.ini".source = ../dotfiles/fanficfare/personal.ini;
	};
}
