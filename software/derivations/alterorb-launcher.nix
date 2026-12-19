# There's a weird bug where audio playback is delayed a while after launch, inconsistently. I don't understand the mechanism. Delay release until I can debug it.

{
	fetchFromGitHub,
	jre_minimal,
	lib,
	makeDesktopItem,
	makeWrapper,
	maven,
}:

let
	jre = jre_minimal.override {
		modules = [
			"java.base"
			"java.desktop"
			"java.net.http"
			"java.naming"
			"jdk.crypto.ec"
		];
	};
in
maven.buildMavenPackage (finalAttrs: {
	pname = "alterorb-launcher";
	version = "3.1.1";

	src = fetchFromGitHub {
		owner = "alterorb";
		repo = "launcher";
		tag = "v${finalAttrs.version}";
		hash = "sha256-ea90LshTWVxYHhaJNojBSIoeuCoBvCvsp1vOKfRFWYU=";
	};

	mvnHash = "sha256-4ywIlvI7A748RBC3BPCq41FFxRvuVpeoVXMtmv3r+Dc=";

	desktop = makeDesktopItem {
		name = "alterorb-launcher";
		desktopName = "AlterOrb Launcher";
		type = "Application";
		exec = "alterorb-launcher";
		icon = "alterorb";
		comment = "Emulator for single-player FunOrb games";
		categories = ["Game"];
	};

	nativeBuildInputs = [ makeWrapper ];

	# the deb build of alterorb sets -Xmx256m; the sh build doesn't; I'm following the sh version and skipping it
	installPhase = ''
		runHook preInstall

		mkdir -p $out/share/modules $out/share/icons $out/share/applications

		install -Dm644 target/modules/* $out/share/modules
		install -Dm644 alterorb.png $out/share/icons

		makeWrapper ${jre}/bin/java $out/bin/alterorb-launcher --add-flags "-cp \"$out/share/modules/*\" net.alterorb.launcher.Bootstrap"

		ln -s "${finalAttrs.desktop}/share/applications/alterorb-launcher.desktop" "$out/share/applications/alterorb-launcher.desktop"

		runHook postInstall
	'';

	meta = with lib; {
		description = "Emulator for single-player FunOrb games";
		homepage = "https://alterorb.net/";
		downloadPage = "https://github.com/alterorb/launcher/releases";
		license = licenses.agpl3Plus;
		sourceProvenance = [sourceTypes.fromSource];
		# maintainers = "twilight-flower" # TODO
		mainProgram = "alterorb-launcher";
		platforms = lib.platforms.linux;
	};
})
