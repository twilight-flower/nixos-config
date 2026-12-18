{ pkgs, ... }:

{
	imports =
		[
			./hardware-configuration.nix # Auto-generated via `nixos-generate-config`
			./software.nix
		];

	boot.loader = {
		grub = {
			enable = true;
			efiSupport = true;
			device = "nodev";
			useOSProber = true;
			default = "saved";
			extraConfig = ''
				video=HDMI-A-1:D video:DP-3:d
			'';
		};
		efi.canTouchEfiVariables = true;
		timeout = 10;
	};

	networking.hostName = "alice"; # Define your hostname.

	# Configure network proxy if necessary
	# networking.proxy.default = "http://user:password@proxy:port/";
	# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

	# Enable networking
	networking.networkmanager.enable = true;

	# Set your time zone.
	time.timeZone = "America/Chicago";

	# Select internationalisation properties.
	i18n.defaultLocale = "en_US.UTF-8";
	i18n.extraLocales = ["ja_JP.UTF-8/UTF-8"];

	# TODO: figure out how to add a sane time-display-locale

	i18n.extraLocaleSettings = {
		LC_ADDRESS = "en_US.UTF-8";
		LC_IDENTIFICATION = "en_US.UTF-8";
		LC_MEASUREMENT = "en_US.UTF-8";
		LC_MONETARY = "en_US.UTF-8";
		LC_NAME = "en_US.UTF-8";
		LC_NUMERIC = "en_US.UTF-8";
		LC_PAPER = "en_US.UTF-8";
		LC_TELEPHONE = "en_US.UTF-8";
		LC_TIME = "en_US.UTF-8";
	};

	# Enable CUPS to print documents.
	services.printing.enable = true;
	services.printing.cups-pdf.enable = true;

	# Enable sound with pipewire.
	services.pulseaudio.enable = false;
	security.rtkit.enable = true;
	services.pipewire = {
		enable = true;
		alsa.enable = true;
		alsa.support32Bit = true;
		pulse.enable = true;
		# If you want to use JACK applications, uncomment this
		#jack.enable = true;

		# use the example session manager (no others are packaged yet so this is enabled by default,
		# no need to redefine it in your config for now)
		#media-session.enable = true;
	};

	# Define a user account. Don't forget to set a password with ‘passwd’.
	users.users.alyssa = {
		isNormalUser = true;
		description = "Alyssa";
		extraGroups = [ "networkmanager" "wheel" ];
		packages = with pkgs; [
			(makeAutostartItem {
				name = "firefox";
				package = firefox;
			})
			(makeAutostartItem {
				name = "autostart-script";
				package = makeDesktopItem {
					name = "autostart-script";
					desktopName = "Autostart Script";
					exec = "/home/alyssa/Miscellanea/Programming/Shell/Autostart/autostart.nu";
				};
			})
		];
	};

	# Some programs need SUID wrappers, can be configured further or are
	# started in user sessions.
	# programs.mtr.enable = true;
	# programs.gnupg.agent = {
	#   enable = true;
	#   enableSSHSupport = true;
	# };

	# List services that you want to enable:

	# Enable the OpenSSH daemon.
	# services.openssh.enable = true;

	# Open ports in the firewall.
	# networking.firewall.allowedTCPPorts = [ ... ];
	# networking.firewall.allowedUDPPorts = [ ... ];
	# Or disable the firewall altogether.
	# networking.firewall.enable = false;

	environment.sessionVariables.NIXOS_OZONE_WL = "1";

	hardware.bluetooth.enable = true;

	fonts.packages = with pkgs; [
		noto-fonts # I *think* this only covers a subset of the fonts and the subsequent lines are needed?
		noto-fonts-color-emoji
		noto-fonts-cjk-sans
		noto-fonts-cjk-serif
		noto-fonts-lgc-plus # Not entirely sure what this one packages
	];

	hardware.i2c.enable = true; # Combine with ddcutil system package in software.nix for better color management through KDE

	i18n.inputMethod = { # NEEDS SOME TESTING TO CONFIRM WORKINGNESS
		enable = true;
		type = "fcitx5";
		fcitx5 = {
			waylandFrontend = true;
			addons = with pkgs; [ 
				fcitx5-mozc
			];
			settings.inputMethod = {
				GroupOrder."0" = "Default";
				"Groups/0" = {
					Name = "Default";
					"Default Layout" = "us";
					DefaultIM = "mozc";
				};
				"Groups/0/Items/0".Name = "keyboard-us";
				"Groups/0/Items/1".Name = "mozc";
			};
		};
	};

	# TODO: wireguard config for MEGA VPN
	# TODO: figure out wireless regdomain config

	# This value determines the NixOS release from which the default
	# settings for stateful data, like file locations and database versions
	# on your system were taken. It‘s perfectly fine and recommended to leave
	# this value at the release version of the first install of this system.
	# Before changing this value read the documentation for this option
	# (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
	system.stateVersion = "25.11"; # Did you read the comment?
}
