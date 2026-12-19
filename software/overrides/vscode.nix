{pkgs, ...}:

{
	imports = [
		../home-manager.nix
	];

	environment.systemPackages = with pkgs; [
		(vscode-with-extensions.override {
			vscodeExtensions = with vscode-extensions; [
				# Haskell
				haskell.haskell

				# Nix
				bbenoist.nix

				# Nushell
				thenuprojectcontributors.vscode-nushell-lang

				# Python
				ms-python.python
				ms-python.vscode-pylance
				# Make sure this is sufficient to get good language-server-behavior without Python Debugger or Python Environments

				# Rust
				rust-lang.rust-analyzer

				# TOML
				tamasfe.even-better-toml
				# I may want to try a different one at some point; I don't love this one's syntax-highlights and as of 2026-01-15 it lacks TOML 1.1 support

				# More extensions go here as I find more extensions I want
			];
		})
	];

	home-manager.users.alyssa = {
		xdg.configFile."Code/User/settings.json".source = ../../dotfiles/vscode/settings.json;
	};
}
