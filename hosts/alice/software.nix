{ inputs, lib, pkgs, ... }:

{
	nixpkgs.config.allowUnfree = true;

	nixpkgs.overlays = [
		(final: prev: {
			unstable = import inputs.nixpkgs-unstable {
				inherit (prev.stdenv.hostPlatform) system;
				inherit (prev) config;
			};
		})
	];

	###################################
	##   Configured in other files   ##
	###################################

	imports = [
		# Software with bundled options I've factored into separate files to make bundling clear
		../../modules/cdemu.nix
		../../modules/firefox.nix
		../../modules/gallery-dl.nix
		../../modules/halloy.nix
		../../modules/home-manager.nix
		../../modules/makemkv.nix
		../../modules/nushell.nix
		../../modules/piper.nix # Only relevant as long as I have a relevantly-configurable mouse
		../../modules/ssh.nix

		# Software with overrides relative to package default
		../../modules/overrides/fanficfare.nix # More recent version than on nixpkgs
		../../modules/overrides/vlc.nix # Has makemkv/libmmbd plugged into it
		../../modules/overrides/vscode.nix # Simple with-extensions override

		# Personal derivations (for cases where they're implemented in modular form and so need import rather than callPackage)
		# ../../pkgs/mokuro-reader/module.nix # Outdated, also not that urgently useful
	];

	#############################
	##   Desktop environment   ##
	#############################

	# Enable SDDM and Plasma
	services.displayManager.plasma-login-manager.enable = true;
	services.desktopManager.plasma6.enable = true;

	##########################
	##   Modular software   ##
	##########################

	programs.chromium = {
		enable = true;
		enablePlasmaBrowserIntegration = true;
		# Check for relevant features, and reread wiki for other relevant customizations
	};
	services.colord.enable = true; # For use with Plasma; maybe factor to its own module?
	services.deluge.enable = true;
	services.fwupd.enable = true;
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
	programs.kclock.enable = true;
	programs.kdeconnect.enable = true;
	# services.mokuro-reader.enable = true;
	programs.nano.enable = true; # Defaults true
	programs.obs-studio.enable = true;
	security.sudo = {
		enable = true; # Defaults true
		extraConfig = ''
			Defaults passwd_timeout=0
		'';
	};
	services.syncthing = {
		enable = true;
		openDefaultPorts = true;
		# There's lots more here; I can potentially do my whole config declaratively here maybe?
	};
	programs.thunderbird.enable = true; # Config can also be defined here
	virtualisation.waydroid.enable = true; # Should maybe go in main config instead?

	# Things I grudgingly might need for dev purposes but don't otherwise super want around

	virtualisation.docker.enable = true; # Wiki talks about wrappers around compose, but compose seems already built in with the main package? Might need more testing
	# services.lighttpd.enable = true;

	#############################
	##   Nonmodular software   ##
	#############################

	environment.systemPackages = with pkgs; [
		# Main software-pile

		android-tools
		audacity
		binary-object-scanner
		bitwarden-desktop
		borgbackup
		cabal-install
		calibre
		cargo-dist
		cargo-msrv
		chromium
		pkgsRocm.comfyui # doesn't actually work, because I don't have CUDA. Fixes may merge in from https://github.com/utensils/comfyui-nix/pull/112 given time?
		cyanrip
		discord
		discordchatexporter-cli
		element-desktop
		featherpad # Consider researching alternatives at some point
		file
		ghc
		# ghostty # Experiment with config; might end up replacing Konsole viably, I don't know
		gimp
		graphviz
		halloy
		handbrake
		haskell-language-server
		heroic
		hugo # Delete once I've migrated my sites off of Hugo dependence
		hydrus
		imagemagick
		inkscape
		jq
		kdePackages.kamoso
		kdePackages.kgraphviewer
		kdePackages.korganizer
		krename
		kdePackages.kweather # Awkward; see if better alternatives exist
		kid3
		libqalculate
		libreoffice-qt
		lmstudio
		lutris
		magic-wormhole
		mediainfo
		mediainfo-gui
		megasync
		miniserve
		mkvtoolnix
		mokuro
		mpv
		obsidian
		pandoc
		kdePackages.partitionmanager
		profile-cleaner
		python3
		qalculate-qt
		qdirstat
		quodlibet-full
		readest
		redumper
		ruff
		rustup
		sigil
		signal-desktop
		sqlitebrowser
		syncplay
		trash-cli
		unzip
		uv
		vita3k
		vorta
		wineWow64Packages.staging # Possibly replace with stable once stable has merged in AF_UNIX support
		winetricks
		wget
		xrandr
		yacreader
		yt-dlg # No nice start shortcut; see about patching one in
		yt-dlp
		zip
		zulip

		# Games

		bolt-launcher # Runescape; I may replace this later with a non-Nix-managed copy of the official launcher appimage
		kdePackages.kmines # Minesweeper; bit mediocre; look into better alternatives
		prismlauncher # Minecraft

		# Things I grudgingly might need for dev purposes but don't otherwise super want around

		# awscli # there's also awscli2; unsure about differences, but awscli matches the one I had on Arch
		# doctl
		# godot
		# lighttpd # (works via services.lighttpd.enable etc.)
		# virtualbox or vmware or something

		# Installs for integration with other programs

		kdePackages.akonadi-calendar # korganizer
		kdePackages.audiocd-kio # plasma
		kdePackages.colord-kde # plasma
		gcc # rustup
		hunspell # spellcheck
		hunspellDicts.en_US # spellcheck
		hyphenDicts.en_US # spellcheck
		# kdePackages.kio-gdrive # for KOrganizer to handle Google Calendar, possibly
		# libappindicator # for some programs' taskbar widgets, possibly
		nil # nix language server
		unrar # for calibre

		# Unstable

		# Any relevant unstable packages go here

		# Personal derivations

		(callPackage ../../pkgs/alterorb-launcher.nix {})
		(callPackage ../../pkgs/bt-dualboot.nix {})
		(callPackage ../../pkgs/eqonomize.nix {})
		(callPackage ../../pkgs/grist-desktop.nix {})
		(callPackage ../../pkgs/rib.nix {})
	];

	###############################
	##   To be packaged myself   ##
	###############################

	# crossover (if not beaten to it; see https://github.com/NixOS/nixpkgs/pull/566996)
	# dolphin-megasync
	# fanficfare (modern version with camoufox, unlike the nixpkgs version as of 2026-12)
	# foreign-language-text-reader (...if there's a verifiable legit source in the face of Whatever Is Going On with hapepo23)
	# kindlegen # (was on nixpkgs in ye olde dayes, got removed when Amazon dropped official support, see about building with the old derivation and the AUR version's archive.org link (or possibly the version from Kindle Previewer?))
	# kosmos-funorb-launcher
	# lostcity
	# mpf-check
	# rift
	# tumblr-backup

	#############################
	##   Managed via not-Nix   ##
	#############################

	# MusicBee
	#   Installed via wine
	#   Setup:
	#
	#   ```nu
	#   $env.WINEPREFIX = $env.HOME | path join .local share wineprefixes musicbee
	#   let musicbee = $env.WINEPREFIX | path join drive_c 'Program Files (x86)' MusicBee
	#   let musicbee_plugins = $musicbee | path join Plugins
	#   let musicbee_user_dir = $env.WINEPREFIX | path join drive_c users alyss
	#
	#   with-env {WINEDLLOVERRIDES: 'mscoree,mshtml='} { wineboot -u } # Spin up wine in the prefix
	#   wine reg add 'HKCU\Software\Wine\DllOverrides' /v winemenubuilder.exe /t REG_SZ /d '' /f # Prevent wineprefix from messing with file associations / menu entries
	#   winetricks -q dotnet48 xmllite corefonts cjkfonts fontsmooth=rgb # Install dependencies; dotnet48 and xmllite are required, the others are optional to improve display
	#
	#   # At this point, iff on hidpi display, set scaling for that. (But initial testing is skipping that part.)
	#   # Download musicbee installer from https://getmusicbee.com/downloads/ and mprisbee plugin from https://github.com/UrbanCMC/mb_MPRISBee/releases
	#
	#   wine MusicBeeSetup_3_7_Update1.exe /S # S for silent install
	#   unzip -o mb_MPRISBee.zip -d $musicbee_plugins
	#
	#   mkdir ($musicbee_user_dir | path join Music MusicBee)
	#   ln -sT ~/Music ($musicbee_user_dir | path join 'Synced Music')
	#
	#   # At this point, set up MEGA library sync of my MusicBee library into the newly-created library directory
	#
	#   # TODO: CLI and desktop shortcuts for convenient launch
	#   ```

	# Rust
	#   Managed via rustup
	#   Setup: `rustup default stable`
	#   Update: `rustup update`

	# Waydroid (waydroid) (TODO)
}
