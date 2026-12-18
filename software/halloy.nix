{pkgs, ...}:

{
	imports = [
		./nix-maid.nix
	];

	environment.systemPackages = [pkgs.halloy];
	users.users.alyssa.maid = {
		file.xdg_config."halloy/config.toml".source = ../dotfiles/halloy/config.toml;
	};
}
