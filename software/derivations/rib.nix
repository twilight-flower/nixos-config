{
	fetchFromGitHub,
	lib,
	rustPlatform,
}:

rustPlatform.buildRustPackage rec {
	pname = "rib";
	version = "0.1.1";

	src = fetchFromGitHub {
		owner = "twilight-flower";
		repo = "rib";
		tag = "v${version}";
		hash = "sha256-sD77R8CK4tJ4DU/oFsZLOHXhpCzABgecM6O+146HesQ=";
	};

	cargoHash = "sha256-Paz/70vfVqC7+dVqxzd+qrRvSToBOmwkVh8mGg1pVSI=";

	meta = with lib; {
		description = "Lightweight desktop EPUB reader with web-browser-based display";
		homepage = "https://github.com/twilight-flower/rib";
		downloadPage = "https://github.com/twilight-flower/rib/releases";
		changelog = "https://github.com/twilight-flower/rib/releases";
		license = licenses.mit;
		sourceProvenance = [sourceTypes.fromSource];
		# maintainers = "twilight-flower" # TODO
		mainProgram = "rib";
		platforms = lib.platforms.linux;
	};
}
