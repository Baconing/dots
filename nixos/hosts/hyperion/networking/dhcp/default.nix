_: {
    imports = [
        ./iot.nix
        ./mgmt.nix
        ./network.nix
        ./servers.nix
        ./trusted.nix
    ];

    services.kea.dhcp4 = {
        enable = true;
        settings = {
            interfaces-config.interfaces = [ "lan" ];
            lease-database = {
                type = "memfile";
                persist = true;
                name = "/var/lib/kea/dhcp4.leases";
            };
            subnet4 = [
                {
                    id = 1;
                    subnet = "192.168.1.1/24";
                    pools = [
                        { pool = "192.168.1.2 - 192.168.1.254"; }
                    ];
                }
            ];
        };
    };
}