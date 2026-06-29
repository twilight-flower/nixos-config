{...}:

{
	programs.ssh = {
		# enable = true; # Apparently can't be disabled for some reason
		startAgent = true;
		enableAskPassword = true;
	};
	environment.variables = {
		SSH_ASKPASS_REQUIRE = "prefer"; # Use SSH agent
	};
}
