_: {
    systemd.network.links = {
        "10-wan" = {
            matchConfig.MACAddress = "aa:bb:cc:dd:ee:ff";
            linkConfig.Name = "wan";
        };
        "10-lan" = {
            matchConfig.MACAddress = "aa:bb:cc:dd:ee:00";
            linkConfig.Name = "lan";
        };
    };
}