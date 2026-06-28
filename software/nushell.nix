{pkgs, ...}:

{
	imports = [
		./nix-maid.nix
	];

	environment.systemPackages = [pkgs.nushell];
	users.users.alyssa = {
		maid = {
			file.xdg_config."nushell/config.nu".source = ../dotfiles/nushell/config.nu;
		};
		shell = pkgs.nushell;
	};
}
