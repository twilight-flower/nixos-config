{ config, lib, pkgs, ... }:

let
	cfg = config.services.mokuro-reader;
in
{
	options.services.mokuro-reader = {
		enable = lib.mkEnableOption "mokuro-reader, a web reader for mokuro-processed manga";

		package = lib.mkOption {
			type = lib.types.package;
			default = pkgs.callPackage ./package.nix {};
			defaultText = lib.literalExpression "pkgs.callPackage ./package.nix {}";
			description = "The mokuro-reader static-site package to serve.";
		};

		address = lib.mkOption {
			type = lib.types.str;
			default = "127.0.0.1";
			description = "Address for the server to listen on. Use 0.0.0.0 to serve to the whole LAN (e.g. for reading on a tablet), likely in combination with openFirewall.";
		};

		port = lib.mkOption {
			type = lib.types.port;
			default = 8484;
			description = "Port for the server to listen on.";
		};

		openFirewall = lib.mkOption {
			type = lib.types.bool;
			default = false;
			description = "Whether to open the server's port in the firewall.";
		};
	};

	config = lib.mkIf cfg.enable {
		systemd.services.mokuro-reader = {
			description = "Mokuro web reader";
			after = [ "network.target" ];
			wantedBy = [ "multi-user.target" ];
			serviceConfig = {
				ExecStart = "${lib.getExe pkgs.static-web-server} --host ${cfg.address} --port ${toString cfg.port} --root ${cfg.package}/share/mokuro-reader --page-fallback ${cfg.package}/share/mokuro-reader/index.html";
				DynamicUser = true;

				# Disable unnecessary capabilities; all the server needs is read access to the store and to its listening socket.
				# This is maybe overkill? Examine comparable packages to determine whether I can get away with dropping these lines
				CapabilityBoundingSet = "";
				LockPersonality = true;
				MemoryDenyWriteExecute = true;
				PrivateDevices = true;
				ProcSubset = "pid";
				ProtectClock = true;
				ProtectControlGroups = true;
				ProtectHome = true;
				ProtectHostname = true;
				ProtectKernelLogs = true;
				ProtectKernelModules = true;
				ProtectKernelTunables = true;
				ProtectProc = "invisible";
				ProtectSystem = "strict";
				RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
				RestrictNamespaces = true;
				RestrictRealtime = true;
				SystemCallArchitectures = "native";
				SystemCallFilter = [ "@system-service" "~@privileged" ];
			};
		};

		networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
	};
}
