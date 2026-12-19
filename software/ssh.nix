{...}:

{
	programs.ssh = {
		# enable = true; # Apparently can't be disabled for some reason
		startAgent = true;
		enableAskPassword = true;
		extraConfig = "AddKeysToAgent yes";
	};
	environment.variables = {
		SSH_ASKPASS_REQUIRE = "prefer"; # Integrate SSH agent with KWallet
	};
}
