{ config, lib, pkgs, ... }:

{
	nixpkgs.hostPlatform = "x86_64-linux";

	wsl.enable = true;
	wsl.defaultUser = "nixos"; # Changing this would be complicated for esoteric nixos-wsl reasons, and thus probably not worth the bother
	wsl.startMenuLaunchers = true; # Pass GUI apps installed here up into the Windows start menu
	wsl.useWindowsDriver = true; # GPU passthrough from host

	wsl.ssh-agent.enable = true; # SSH agent and keys passthrough from host
	wsl.wslConf.automount.options = "metadata,uid=1000,gid=100,umask=022"; # Set host mount permissions to enable ssh config inclusion

	nix.settings = {
		experimental-features = [ "nix-command" "flakes" ];
		auto-optimise-store = true; # Save space by hardlinking identical files in the store
	};
	# nix.gc = {
	# 	# More aggressive garbage-collection than the default
	# 	automatic = true;
	# 	dates = "weekly";
	# 	options = "--delete-older-than 30d";
	# };

	environment.systemPackages = with pkgs; [
		# Plausibly a bunch of these are removable
		wget       # generally handy; also needed by VS Code's WSL extension
		xeyes      # tiny X11 test app
		mesa-demos # glxinfo / glxgears, for checking OpenGL
		waypipe    # Wayland-native alternative to X forwarding (needs waypipe on the VM too)
	];

	programs.git = {
		enable = true;
		config = {
			init = {
				defaultBranch = "main";
			};
			user = {
				name = "Alyssa";
				email = "alyssa@mountainlair.net";
			};
		};
	};
	programs.nix-ld.enable = true; # For VSCode; disable if I end up not using VSCode's WSL extension
	programs.ssh = {
		setXAuthLocation = true; # Required for X forwarding
		# Compression and ServerKeepAliveInterval help with X forwarding too
		extraConfig = ''
			Include "/mnt/c/Users/alyss/Miscellanea/Programming/Claude Code/_Devbox/devbox_ssh.conf"

			Host enakhra
				ForwardX11 yes
				ForwardX11Trusted yes
				Compression yes
				ServerAliveInterval 30
				UserKnownHostsFile /mnt/c/Users/alyss/.ssh/known_hosts
		'';
	};

	environment.shellAliases = {
		rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config#nixos";
	};

	# This value determines the NixOS release from which the default
	# settings for stateful data, like file locations and database versions
	# on your system were taken. It's perfectly fine and recommended to leave
	# this value at the release version of the first install of this system.
	# Before changing this value read the documentation for this option
	# (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
	system.stateVersion = "26.11";
}
