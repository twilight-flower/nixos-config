{pkgs, ...}:

{
	imports = [
		./home-manager.nix
	];

	environment.systemPackages = [pkgs.nushell];
	users.users.alyssa.shell = pkgs.nushell;
	home-manager.users.alyssa = {
		xdg.configFile."nushell/config.nu".source = ../dotfiles/nushell/config.nu;
	};
}
