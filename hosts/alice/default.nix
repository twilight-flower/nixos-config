{ pkgs, ... }:

{
	imports =
		[
			./hardware-configuration.nix # Auto-generated via `nixos-generate-config`
			./software.nix
		];

	nix.channel.enable = false;
	nix.settings = {
		experimental-features = [ "nix-command" "flakes" ];
		auto-optimise-store = true;
	};

	fileSystems."/mnt/windows" = {
		device = "/dev/disk/by-uuid/B6F2A3A0F2A362FB";
		fsType = "ntfs3";
		options = [ "uid=1000" "gid=100" "umask=077" "nofail" ];
	};

	boot.loader = {
		grub = {
			enable = true;
			efiSupport = true;
			device = "nodev";
			useOSProber = true;
			default = "saved";
			# Claude thinks this config below probably doesn't actually do anything; check and perhaps remove
			extraConfig = ''
				video=HDMI-A-1:D video:DP-3:d
			'';
		};
		efi.canTouchEfiVariables = true;
		timeout = 10;
	};

	boot.kernelParams = [ "ttm.pages_limit=25165824" ]; # 96GiB of TTM-available memory. (Pages are 4KiB apiece.)

	zramSwap.enable = true;
	services.earlyoom.enable = true;

	networking.hostName = "alice";
	networking.networkmanager.enable = true;
	boot.extraModprobeConfig = ''
		options cfg80211 ieee80211_regdom="US"
	'';

	time.timeZone = "America/Chicago";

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

	services.printing.enable = true;
	services.printing.cups-pdf.enable = true;

	services.pulseaudio.enable = false;
	security.rtkit.enable = true;
	services.pipewire = {
		enable = true;
		alsa.enable = true;
		alsa.support32Bit = true;
		pulse.enable = true;
	};

	# Don't forget to set a password with ‘passwd’.
	users.users.alyssa = {
		isNormalUser = true;
		description = "Alyssa";
		extraGroups = [ "networkmanager" "wheel" ];
		packages = with pkgs; [
			(makeAutostartItem {
				name = "autostart-script";
				package = makeDesktopItem {
					name = "autostart-script";
					desktopName = "Autostart Script";
					exec = "/home/alyssa/Miscellanea/Programming/Shell/Autostart/autostart.nu";
				};
			})
			(makeAutostartItem {
				name = "discord";
				package = discord;
				appendExtraArgs = [ "--start-minimized" ];
			})
			(makeAutostartItem {
				name = "firefox";
				package = firefox;
			})
			(makeAutostartItem {
				name = "thunderbird";
				package = thunderbird;
			})
		];
	};

	environment.sessionVariables.NIXOS_OZONE_WL = "1";

	hardware.bluetooth.enable = true;

	fonts.packages = with pkgs; [
		noto-fonts
		noto-fonts-color-emoji
		noto-fonts-cjk-sans
		noto-fonts-cjk-serif
	];

	i18n.inputMethod = {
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

	# This value determines the NixOS release from which the default
	# settings for stateful data, like file locations and database versions
	# on your system were taken. It‘s perfectly fine and recommended to leave
	# this value at the release version of the first install of this system.
	# Before changing this value read the documentation for this option
	# (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
	system.stateVersion = "25.11"; # Did you read the comment?

	# As with system.stateVersion, don't change this without notable good reason (or when moving to a new machine).
	home-manager.users.alyssa.home.stateVersion = "26.11";
}
