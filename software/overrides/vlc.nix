# VLC, rigged for encrypted blu-ray playback by swapping MakeMKV's libmmbd in
# for libaacs and libbdplus, the same way Arch does it via symlinks in /usr/lib
# (https://wiki.archlinux.org/title/Blu-ray#Using_MakeMKV). Stock libaacs and
# libbdplus only handle discs whose keys appear in a manually-maintained
# KEYDB.cfg, which is perpetually out of date; libmmbd instead decrypts with
# MakeMKV's engine, so anything MakeMKV can rip, VLC can play.
#
# The wiring is more roundabout than Arch's because nixpkgs' vlc hardcodes the
# store path of its libbluray, which in turn hardcodes the store paths it loads
# libaacs and libbdplus from. Rather than vlc.override (which would recompile
# vlc from source on every update), replaceDependency grafts the libmmbd-backed
# libbluray into the cached vlc binaries by rewriting the store paths inside them.
#
# Requires MakeMKV to be installed (see makemkv.nix) and registered/in-beta,
# since libmmbd works by driving makemkvcon. If blu-rays stop playing, check
# that MakeMKV itself still rips them before blaming this plumbing; a lapsed
# beta key fails here too. `LIBMMBD_TRACE=1 vlc` in a terminal shows what
# libmmbd is doing, if debugging is ever needed.

{ pkgs, ... }:

let
	# libmmbd implements both libaacs's and libbdplus's APIs, so a single package presenting it under both sonames can stand in for the pair
	libmmbd = pkgs.runCommand "libmmbd-as-libaacs-libbdplus" {} ''
		mkdir -p $out/lib
		for name in libaacs libbdplus libmmbd; do
			ln -s ${pkgs.makemkv}/lib/libmmbd.so.0 $out/lib/$name.so.0
			ln -s ${pkgs.makemkv}/lib/libmmbd.so.0 $out/lib/$name.so
		done
	'';

	# The same configuration as nixpkgs' libbluray-full (which is what vlc builds against), except with the decryption libraries swapped out
	libbluray-mmbd = pkgs.libbluray.override {
		withAACS = true;
		libaacs = libmmbd;
		withBDplus = true;
		libbdplus = libmmbd;
		withJava = true; # BD-J support, for disc menus
	};

	vlc-grafted = pkgs.replaceDependency {
		drv = pkgs.vlc;
		oldDependency = pkgs.libbluray-full;
		newDependency = libbluray-mmbd;
	};

	# libmmbd does its work by running makemkvcon, which it looks for in $MAKEMKVCON and /usr/{local/,}bin; the latter don't exist here, hence wrappers setting the former. The .desktop files point at the unwrapped binary by absolute store path, so they get retargeted at the wrapper too.
	vlc = pkgs.symlinkJoin {
		name = "vlc-with-mmbd";
		paths = [ vlc-grafted ];
		nativeBuildInputs = [ pkgs.makeWrapper ];
		postBuild = ''
			for bin in $out/bin/*; do
				[ "$(basename "$bin")" = vlc-wrapper ] && continue
				wrapProgram "$bin" --set-default MAKEMKVCON ${pkgs.makemkv}/bin/makemkvcon
			done

			for f in $out/share/applications/*.desktop; do
				target=$(readlink "$f")
				rm "$f"
				sed "s|${vlc-grafted}|$out|g" "$target" > "$f"
			done
		'';
	};
in
{
	environment.systemPackages = [ vlc ];
}
