{
	fetchFromGitHub,
	lib,
	stdenv,
	qt6,
}:

stdenv.mkDerivation (finalAttrs: {
	pname = "eqonomize";
	version = "1.5.14";

	src = fetchFromGitHub {
		owner = "Eqonomize";
		repo = "Eqonomize";
		tag = "v${finalAttrs.version}";
		hash = "sha256-eDAlBFt/fIF6YUc5UJf8O7dlrgc8B3+b8XOAAvxyH9Y=";
	};

	buildInputs = with qt6; [
		qtbase
		qtcharts
	];

	nativeBuildInputs = with qt6; [
		qmake
		qttools # for lrelease
		wrapQtAppsHook
	];

	preConfigure = ''
		lrelease Eqonomize.pro
	'';

	meta = {
		description = "Personal accounting software, with focus on efficiency and ease of use for small households";
		homepage = "https://eqonomize.github.io/";
		downloadPage = "https://eqonomize.github.io/downloads.html";
		changelog = "https://eqonomize.github.io/news.html";
		license = lib.licenses.gpl3Plus;
		sourceProvenance = [lib.sourceTypes.fromSource];
		# maintainers = "twilight-flower" # TODO
		mainProgram = "eqonomize";
		platforms = lib.platforms.linux;
	};
})
