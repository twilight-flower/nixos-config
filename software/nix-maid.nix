{...}:

let
	nix-maid = import (fetchTarball "https://github.com/viperML/nix-maid/archive/d362e71ba087919822ec4f5c41b7572d828c749e.tar.gz");
in
{
	imports = [
		nix-maid.nixosModules.default
	];
}
