{...}:

let
	nix-maid = import (fetchGit {
		url = "https://codeberg.org/viperML/nix-maid";
		rev = "c2fe209b8bee07195fd0fc5e4379aba0b4b0a055";
	});
in
{
	imports = [
		nix-maid.nixosModules.default
	];
}
