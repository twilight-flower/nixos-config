{
	chntpw,
	fetchFromGitHub,
	lib,
	python3Packages,
}:

python3Packages.buildPythonApplication (finalAttrs: {
	pname = "bt-dualboot";
	version = "1.0.1";
	pyproject = true;

	src = fetchFromGitHub {
		owner = "x2es";
		repo = "bt-dualboot";
		tag = "v${finalAttrs.version}";
		hash = "sha256-/V94RMBseJ1fMe6YaCImHKYmwPzFNE+C5+xoiMj2Vl4=";
	};

	build-system = with python3Packages; [ poetry-core ];

	makeWrapperArgs = [
		"--prefix"
		"PATH"
		":"
		(lib.makeBinPath [ chntpw ])
	];

	pythonImportsCheck = [ "bt_dualboot" ];

	meta = {
		description = "Sync Bluetooth for dualboot Linux and Windows";
		homepage = "https://github.com/x2es/bt-dualboot";
		license = lib.licenses.mit; # Not included on GitHub for whatever reason, but included on https://pypi.org/project/bt-dualboot/
		sourceProvenance = [lib.sourceTypes.fromSource];
		# maintainers = "twilight-flower" # TODO
		mainProgram = "bt-dualboot";
		platforms = lib.platforms.linux;
	};
})
