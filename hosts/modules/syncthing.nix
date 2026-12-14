{ config, lib, ... }:
let
  hostname = config.networking.hostName;
  hostSecrets = ../../secrets/hosts/${hostname}.yaml;
in
{
  options.mySystem.syncthingFirewallReady = lib.mkOption {
    type = lib.types.bool;
    default = false;
    internal = true;
    description = "Marker indicating the NixOS Syncthing firewall and host secrets module was imported.";
  };

  config = {
    mySystem.syncthingFirewallReady = true;

    sops.secrets = {
      "syncthing/cert" = {
        sopsFile = hostSecrets;
        group = "users";
        mode = "0440";
      };
      "syncthing/key" = {
        sopsFile = hostSecrets;
        group = "users";
        mode = "0440";
      };
    };

    networking.firewall = {
      allowedTCPPorts = [ 22000 ];
      allowedUDPPorts = [ 22000 21027 ];
    };
  };
}
