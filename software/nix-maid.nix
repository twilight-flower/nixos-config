{...}:

let
	nix-maid = import (fetchTarball "https://codeberg.org/viperML/nix-maid/archive/cdb2642fc53479be55013f0d7728cfabc01f0d19.tar.gz");
in
{
	imports = [
		nix-maid.nixosModules.default
	];
}
