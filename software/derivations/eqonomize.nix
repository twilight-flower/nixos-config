{
	fetchFromGitHub,
	lib,
	stdenv,
	qt6,
}:

stdenv.mkDerivation rec {
	pname = "eqonomize";
	version = "1.5.11";

	src = fetchFromGitHub {
		owner = "Eqonomize";
		repo = "Eqonomize";
		tag = "v${version}";
		hash = "sha256-oSK+d1ZD+RnRudxSMHOK/DGwUl4ovQuy38swRW84HTo=";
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

	meta = with lib; {
		description = "Personal accounting software, with focus on efficiency and ease of use for small households";
		homepage = "https://eqonomize.github.io/";
		downloadPage = "https://eqonomize.github.io/downloads.html";
		changelog = "https://eqonomize.github.io/news.html";
		license = licenses.gpl3Plus;
		sourceProvenance = [sourceTypes.fromSource];
		# maintainers = "twilight-flower" # TODO
		mainProgram = "eqonomize";
		platforms = lib.platforms.linux;
	};
}
