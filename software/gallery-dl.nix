{pkgs, ...}:

{
	imports = [
		./nix-maid.nix
	];

	environment.systemPackages = [pkgs.gallery-dl];
	users.users.alyssa.maid = {
		file.xdg_config."gallery-dl/config.json".source = ../dotfiles/gallery-dl/config.json;
	};
}
