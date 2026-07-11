{ lib, pkgs, ... }:

# let
# 	nixos-unstable = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/e4bae1bd10c9c57b2cf517953ab70060a828ee6f.tar.gz") {}; # 2026-01-16
# in
{
	# Notes

	# In Arch, I have `base` giving me a basic package-stack. Figure out the NixOS equivalent so I can properly enumerate what I've got installed. (nano, sudo, etc, apparently via defaults like programs.nano.enabled = true and so forth; might be hard to get the enumeration.)
	# In Arch, I have `festival` for TTS. But I never use it. Decide whether it's worth grabbing a local equivalent anyway. Also associated with Nix's `speechd`.
	# `fprintd` iff I'm using fingerprint-reader-containing hardware and it doesn't populate into hardware-configuration.nix automatically.
	# Maybe Wine, if I end up finding cases where I'd rather use it here than switch to the Windows side
	# colord and its KDE integration seem to be currently not working. Debug so I can get a non-awful color profile into place.

	nixpkgs.config.allowUnfree = true;

	###################################
	##   Configured in other files   ##
	###################################

	imports = [
		# Software with bundled options I've factored into separate files to make bundling clear
		./software/cdemu.nix
		./software/firefox.nix
		./software/makemkv.nix
		./software/nushell.nix
		./software/piper.nix # Only relevant as long as I have a relevantly-configurable mouse
		./software/ssh.nix

		# Software with overrides relative to package default
		./software/overrides/vlc.nix # Has makemkv/libmmbd plugged into it
		./software/overrides/vscode.nix # Simple with-extensions override

		# Personal derivations (for cases where they're implemented in modular form and so need import rather than callPackage)
		./software/derivations/mokuro-reader/module.nix
	];

	#############################
	##   Desktop environment   ##
	#############################

	# Enable SDDM and Plasma
	services.displayManager.sddm.enable = true; # There's apparently now a native Plasma fork of SDDM. Try switching to that: `plasma-login-manager` in place of `sddm` here, and... something? (Claude thinks `plasmalogin`) in the wallet unlock line below
	services.desktopManager.plasma6.enable = true;

	# Automatically unlock KDE Wallet on login
	security.pam.services.sddm.kwallet.enable = true;

	# Disable unwanted software installed with Plasma by default
	environment.plasma6.excludePackages = with pkgs.kdePackages; [
		elisa
		khelpcenter
		krdp
		(lib.getBin qttools)
	];

	# Software installed with Plasma by default which I'm deliberately leaving enabled
	# ark
	# baloo-widgets
	# discover (given an additional dependency)
	# dolphin
	# dolphin-plugins
	# ffmpegthumbs
	# gwenview # experimental xnview alternative
	# kate
	# konsole
	# okular
	# plasma-browser-integration
	# spectacle
	# qtsensors (given an additional dependency)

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
	services.mokuro-reader.enable = true;
	programs.nano.enable = true; # Defaults true
# 	programs.nix-ld.enable = true; # Unsure whether I'll actually use this; enable if a use emerges
	programs.obs-studio.enable = true;
# 	programs.steam.enable = true; # Only set if I actually develop a need for Steam. At that point, check additional relevant options.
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
# 	services.lighttpd.enable = true;

	#############################
	##   Nonmodular software   ##
	#############################

	environment.systemPackages = with pkgs; [
		# Main software-pile

		android-tools
		audacity
		binary-object-scanner
		# bitwarden-desktop # Broken as of 2026-06-28, pending upstream Electron update
		borgbackup
		calibre
		cargo-dist
		cargo-msrv
		chromium
		cyanrip
		discord
		discordchatexporter-cli
		element-desktop
		fanficfare
		featherpad # Consider researching alternatives at some point
		# firefoxpwa # if Discord has the same problem as on Zeno, and not otherwise. Also requires a Firefox setting; see firefoxpwa package description for details
		file
		foliate # Has enough issues that I'm tempted to drop it and (sigh) fall back on Calibre
		freac
		gimp3 # There's also a gimp3-with-plugins version. Differences are unclear.
		graphviz
		handbrake
		# heroic # Some sort of security issue blocking build as of 2026-06-28
		hexchat
		hugo
		hydrus
		imagemagick
		inkscape
		jq
		kdePackages.kamoso
		kdePackages.kfind # Do I ever actually use this?
		kdePackages.kgraphviewer
		kdePackages.kompare # Do I ever actually use this?
		kdePackages.korganizer
		krename
		kdePackages.kweather # Awkward; see if better alternatives exist
		kid3
		libqalculate
		libreoffice-qt-fresh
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
		# perl # Comes with zipdetails packed in, but also lots of other stuff. Unclear if there's any good way to get zipdetails alone.
		profile-cleaner
		python314 # Might need manual upgrading with yearly releases :(
		qalculate-qt
		qdirstat
		quodlibet # Has a few variants; differences are unclear
		redumper
		ruff
		rustup
		sigil
		# signal-desktop # Some sort of security issue blocking build as of 2026-06-28
		sqlitebrowser
		syncplay
		trash-cli
		uv
		vorta
		wget
		xrandr
		yacreader
		yt-dlg # No nice start shortcut; see about patching one in
		yt-dlp
		zip
		# zulip # Broken as of 2026-06-28 due to dependence on Electron 39, pending upstream update

		# Games

		kdePackages.kmines # Minesweeper; bit mediocre; look into better alternatives
		prismlauncher # Minecraft
		runelite # Runescape; might lose me if Jagex launcher wins me over

		# Things I grudgingly might need for dev purposes but don't otherwise super want around

		# awscli # there's also awscli2; unsure about differences, but awscli matches the one I had on Arch
		# doctl
		# godot
		# lighttpd # (works via services.lighttpd.enable etc.)
		# virtualbox or vmware or something

		# Installs for integration with other programs

		kdePackages.audiocd-kio # plasma
		kdePackages.colord-kde # plasma
		ddcutil # plasma (better color management)
		gcc # rustup
		hunspell # spellcheck
		hunspellDicts.en_US # spellcheck
		hyphenDicts.en_US # spellcheck
		# kdePackages.kio-gdrive # for KOrganizer to handle Google Calendar, possibly
		# libappindicator # for some programs' taskbar widgets, possibly
		nil # nix language server
		unrar # for calibre

		# Unstable

		# Placeholder

		# Personal derivations

		(callPackage ./software/derivations/alterorb-launcher.nix {})
		(callPackage ./software/derivations/eqonomize.nix {})
		(callPackage ./software/derivations/grist-desktop.nix {})
		(callPackage ./software/derivations/rib.nix {})
	];

	###############################
	##   To be packaged myself   ##
	###############################

	# High priority, potential blocker on OS-switch

	# mpf-check
	# stabilitymatrix, or comfyui, or something in that sphere (people had trouble building it in the past; see if I can use the GitHub build action as relevant inspiration)
	# tumblr-utils (will be inconvenient secret-management-wise around API key)

	# Nice-to-have, safe to delay or deprioritize

	# crossover (difficult, see https://github.com/NixOS/nixpkgs/issues/209545)
	# dolphin-megasync
	# foreign-language-text-reader (...if there's a verifiable legit source in the face of Whatever Is Going On with hapepo23)
	# kindlegen # (was on nixpkgs in ye olde dayes, got removed when Amazon dropped official support, see about building with the old derivation and the AUR version's archive.org link (or possibly the version from Kindle Previewer?))
	# kosmos-funorb-launcher
	# lostcity

	#############################
	##   Managed via not-Nix   ##
	#############################

	# Rust
	#   Managed via rustup
	#   Setup: `rustup default stable`
	#   Update: `rustup update`

	# Waydroid (waydroid) (TODO)
}
