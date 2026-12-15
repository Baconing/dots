{ config, ... }:
{
    sops.secrets.wireguard-private-key = {
        sopsFile = ./wireguard.secret.yaml;
    };

    sops.secrets.wireguard-preshared-key = {
        sopsFile = ./wireguard.secret.yaml;
    };

    networking.wireguard = {
        enable = true;
        interfaces.wg0 = {
            ips = ["192.168.10.2/24"];

            listenPort = 51820;

            # public key: lC874VXfC9NDZ00l9Zlje4tAoLkz0pyQq3Woa8J1ugo=
            privateKeyFile = config.sops.secrets.wireguard-private-key.path;

            peers = [
                {
                    name = "router";
                    publicKey = "6GFSjg8oL/fwBft9tCccaJLATDhtJaPiS4+hRY2GHRg=";
                    endpoint = "direct.saturn.ci:51820";

                    allowedIPs = [
                        "192.168.10.0/24"
                        "10.0.0.0/8"
                    ];

                    persistentKeepalive = 25;

                    presharedKeyFile = config.sops.secrets.wireguard-preshared-key.path;
                }
            ];
        };
    };

    networking.firewall = {
        allowedUDPPorts = [ 51820 ];
        trustedInterfaces = [ "wg0" ];
    };
}
