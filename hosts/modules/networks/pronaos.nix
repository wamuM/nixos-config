{ inputs, config, pkgs, ... }:
let
    hostname = config.networking.hostName;
    file = ../../../secrets/hosts/${hostname}.yaml;
in {
    sops.secrets."pronaos/priv_key" = {
        sopsFile = file;
    };
    sops.secrets."pronaos/pres_key" = {
        sopsFile = file;
    };
    sops.secrets."pronaos/address" = {
        sopsFile = file;
    };

    sops.templates."wg-pronaos.conf" = {
        owner = "root";
        mode  = "0600";
        content = ''
            [Interface]
            PrivateKey = ${config.sops.placeholder."pronaos/priv_key"}
            Address = ${config.sops.placeholder."pronaos/address"}
            MTU = 1420
            DNS = 10.22.1.53

            [Peer]
            PublicKey = w6yIzekO1wLeP2KpOB0KNIiPoCQ2IYUg3BH6L7TFBEo=
            PresharedKey = ${config.sops.placeholder."pronaos/pres_key"}
            AllowedIPs = 10.22.0.0/16
            PersistentKeepalive = 30
            Endpoint = pronaos.wamu-m.com:10100
        '';
    };

    networking.wg-quick.interfaces.wg-pronaos.configFile = config.sops.templates."wg-pronaos.conf".path;
}
