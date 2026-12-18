{
	buildNpmPackage,
	fetchFromGitHub,
	fetchurl,
	lib,
}:

buildNpmPackage rec {
	pname = "mokuro-reader";
	version = "1.7.5";

	src = fetchFromGitHub {
		owner = "Gnathonic";
		repo = "mokuro-reader";
		tag = "v${version}";
		hash = "sha256-j0pobvkSVN0YPEh52rvzj4kifGFaTIUfKtsDM6RJWAo=";
	};

	npmDepsHash = "sha256-HO2klfEXT4rjxoIww3QaFMJ0MvxPNMFMIW5oMaebQbc=";

	# Pull adapter-static for use in place of adapter-auto; the latter has trouble working in the Nix environment, and the former is all we need here given the output being in fact a static site.
	adapterStatic = fetchurl {
		url = "https://registry.npmjs.org/@sveltejs/adapter-static/-/adapter-static-3.0.10.tgz";
		hash = "sha256-m3ARzEC2YXMxp+qfExhZISoosbDvz4TB20oiBemPjhg=";
	};

	postPatch = ''
		substituteInPlace svelte.config.js \
			--replace-fail "'@sveltejs/adapter-auto'" "'@sveltejs/adapter-static'" \
			--replace-fail "adapter: adapter()" "adapter: adapter({ fallback: 'index.html' })"

		# Disable Vercel telemetry
		substituteInPlace src/routes/+layout.svelte \
			--replace-fail "inject({ mode: dev ? 'development' : 'production' });" ""
	'';

	npmFlags = [ "--ignore-scripts" ]; # otherwise will run into a script-failure due to lack of .git directory

	preBuild = ''
		mkdir -p node_modules/@sveltejs/adapter-static
		tar -xzf ${adapterStatic} --strip-components=1 -C node_modules/@sveltejs/adapter-static
	'';

	installPhase = ''
		runHook preInstall

		mkdir -p $out/share
		cp -r build $out/share/mokuro-reader

		runHook postInstall
	'';

	meta = with lib; {
		description = "Web-based reader for mokuro-processed manga";
		homepage = "https://github.com/Gnathonic/mokuro-reader";
		changelog = "https://github.com/Gnathonic/mokuro-reader/blob/v${version}/CHANGELOG.md";
		license = licenses.gpl3Only; # Double-check before publishing
		sourceProvenance = [sourceTypes.fromSource];
		# maintainers = "twilight-flower" # TODO
		platforms = lib.platforms.linux;
	};
}
