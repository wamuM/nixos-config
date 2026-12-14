{ config, lib, pkgs, osConfig ? null, ... }:

let
  firewallConfigured =
    (osConfig != null)
    && (osConfig.mySystem.syncthingFirewallReady or false);

  hostname = if osConfig != null then osConfig.networking.hostName else "unknown";
  peerDevices = builtins.filter (d: d != hostname) 
                [ "dereck" "joseph" ];
in
{
  assertions = [
    {
      assertion = firewallConfigured;
      message = ''
        Home Manager Syncthing is enabled, but the companion NixOS module (nixos/syncthing.nix) was not imported!
        Import nixos/syncthing.nix in your NixOS configuration to open firewall ports and decrypt host Syncthing keys.
      '';
    }
  ];

  services.syncthing = {
    enable = true;

    cert = osConfig.sops.secrets."syncthing/cert".path;
    key = osConfig.sops.secrets."syncthing/key".path;

    overrideDevices = true;
    overrideFolders = true;

    settings = {
      gui.enabled = false;
      options.urAccepted = -1;

      devices = {
        "dereck".id = "7UNBNSK-ZJEOQHT-LSOJM2A-DEZV6G2-DZLGZDP-O2BDTUP-ADAGEHM-P36BMAB";
        "joseph".id = "NATYUS3-A2UUU74-33OIUPV-RRBUU42-D23HNAM-OUM3OK5-RCUBGCR-G4SG4AO";
      };

      folders = {
        ".drawer" = {
          path = "${config.home.homeDirectory}/.drawer";
          devices = peerDevices;
          versioning = {
            type = "staggered";
            params = {
              cleanInterval = "3600";
              maxAge = "7776000";
            };
          };
        };
        "vault" = {
          path = "${config.home.homeDirectory}/.Vault-encrypted";
          devices = peerDevices;
          versioning = {
            type = "staggered";
            params = {
              cleanInterval = "3600";
              maxAge = "7776000";
            };
          };
        };

        "documents" = {
          path = "${config.home.homeDirectory}/Documents";
          devices = peerDevices;
          ignorePatterns = [
            "/Charts"
            "/OpenCPN"
            "~$*"
            "*.part"
            "*.crdownload"
          ];
          versioning = {
            type = "trashcan";
            params = {
              cleanoutDays = "30";
            };
          };
        };
      };
    };
  };
}
