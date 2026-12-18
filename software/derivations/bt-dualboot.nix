{
	chntpw,
	fetchFromGitHub,
	lib,
	python3Packages,
}:

python3Packages.buildPythonApplication rec {
	pname = "bt-dualboot";
	version = "1.0.1";
	pyproject = true;

	src = fetchFromGitHub {
		owner = "x2es";
		repo = "bt-dualboot";
		tag = "v${version}";
		hash = "sha256-/V94RMBseJ1fMe6YaCImHKYmwPzFNE+C5+xoiMj2Vl4=";
	};

	build-system = with python3Packages; [ poetry-core ];

	# bt-dualboot runs `reged` from chntpw to read and edit the Windows registry hive
	makeWrapperArgs = [
		"--prefix"
		"PATH"
		":"
		(lib.makeBinPath [ chntpw ])
	];

	pythonImportsCheck = [ "bt_dualboot" ];

	meta = with lib; {
		description = "Sync Bluetooth for dualboot Linux and Windows";
		homepage = "https://github.com/x2es/bt-dualboot";
		license = licenses.mit; # Not included on GitHub for whatever reason, but included on https://pypi.org/project/bt-dualboot/
		sourceProvenance = [sourceTypes.fromSource];
		# maintainers = "twilight-flower" # TODO
		mainProgram = "bt-dualboot";
		platforms = platforms.linux;
	};
}
