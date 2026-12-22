{
	appimageTools,
	fetchurl,
	lib,
	makeDesktopItem,
}:

appimageTools.wrapType2 (finalAttrs: {
	pname = "grist-desktop";
	version = "0.3.18";

	src = fetchurl {
		url = "https://github.com/gristlabs/grist-desktop/releases/download/v${finalAttrs.version}/grist-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
		hash = "sha256-6JfacO4EVy6O4erDtb0YV5Y4wB5c4lYuAbnZ7emj/uQ=";
	};

	desktop = makeDesktopItem {
		name = "grist-desktop";
		desktopName = "Grist Desktop";
		type = "Application";
		exec = "grist-desktop";
		icon = "grist-desktop";
		comment = "Relational spreadsheet viewer and editor";
		categories = ["Office"];
	};

	extraInstallCommands = ''
		# Minimum viable desktop install, currently missing an icon pending my figuring out how best to give it one
		mkdir -p $out/share/applications
		ln -s "${finalAttrs.desktop}/share/applications/grist-desktop.desktop" "$out/share/applications/grist-desktop.desktop"
	'';

	meta = {
		description = "Relational spreadsheet viewer and editor";
		homepage = "https://github.com/gristlabs/grist-desktop";
		downloadPage = "https://github.com/gristlabs/grist-desktop/releases";
		changelog = "https://github.com/gristlabs/grist-desktop/releases";
		license = lib.licenses.asl20;
		sourceProvenance = [lib.sourceTypes.binaryNativeCode];
		# maintainers = "twilight-flower" # TODO
		mainProgram = "grist-desktop";
		platforms = lib.platforms.linux;
	};
})
