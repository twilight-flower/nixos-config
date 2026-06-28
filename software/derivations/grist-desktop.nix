{
	appimageTools,
	fetchurl,
	lib,
}:

appimageTools.wrapType1 rec {
	pname = "grist-desktop";
	version = "0.3.7";

	src = fetchurl {
		url = "https://github.com/gristlabs/grist-desktop/releases/download/v${version}/grist-desktop-${version}-linux-x86_64.AppImage";
		hash = "sha256-WfqnqOubrEQ8Wnx6VltjDYbDzSgtl+5g2rlOeJbqhaE=";
	};

	# TODO: give this a decent desktop entry

	meta = with lib; {
		description = "Relational spreadsheet viewer and editor";
		homepage = "https://github.com/gristlabs/grist-desktop";
		downloadPage = "https://github.com/gristlabs/grist-desktop/releases";
		changelog = "https://github.com/gristlabs/grist-desktop/releases";
		license = licenses.asl20;
		sourceProvenance = [sourceTypes.binaryNativeCode];
		# maintainers = "twilight-flower" # TODO
		mainProgram = "grist-desktop";
		platforms = ["x86_64-linux"];
	};
}
