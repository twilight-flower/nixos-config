{
	fetchFromGitHub,
	lib,
	rustPlatform,
}:

rustPlatform.buildRustPackage (finalAttrs: {
	pname = "rib";
	version = "0.1.4";

	src = fetchFromGitHub {
		owner = "twilight-flower";
		repo = "rib";
		tag = "v${finalAttrs.version}";
		hash = "sha256-aQvL8MkHaWt947LU4R+we8b0gmuarV4KbfKq3c61rfo=";
	};

	cargoHash = "sha256-1q29i4ktHy4SI6hd80Tw7amHPj1So0WxaOi2kMGLNPo=";

	meta = {
		description = "Lightweight desktop EPUB reader with web-browser-based display";
		homepage = "https://github.com/twilight-flower/rib";
		downloadPage = "https://github.com/twilight-flower/rib/releases";
		changelog = "https://github.com/twilight-flower/rib/releases";
		license = lib.licenses.mit;
		sourceProvenance = [lib.sourceTypes.fromSource];
		# maintainers = "twilight-flower" # TODO
		mainProgram = "rib";
		platforms = lib.platforms.linux;
	};
})

