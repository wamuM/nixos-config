{ inputs, config, pkgs, ... }:
let
    hostname = config.networking.hostName;
    file = ../../../secrets/hosts/${hostname}.yaml;
in {
    sops.secrets."proton/vpn/priv_key" = {
        sopsFile = file;
    };

    networking.wg-quick.interfaces.wg-proton = {
        # From Proton config (10.2.0.2/32 does not overlap 10.22.0.0/16)
        address = [ "10.2.0.2/32" "2a07:b944::2:2/128" ];

        # Points to the sops secret declared above
        privateKeyFile = config.sops.secrets."proton/vpn/priv_key".path;

        peers = [
            {
                # Proton DE#389
                publicKey = "8ex7XSdk16ZIP+NeMqrU79rSHCY7oVQHqLGrM7vYsRs=";
                allowedIPs = [ "0.0.0.0/0" "::/0" ];
                endpoint = "149.88.102.110:51820";
                persistentKeepalive = 25;
            }
        ];
    };
}
