_: {
  systemd.network.networks = {
    "30-wan" = {
      matchConfig.Name = "wan";
      networkConfig = {
        DHCP = "yes";
        IPv6AcceptRA = true;
      };
    };

    "30-lan" = {
      matchConfig.Name = "lan";
      vlan = [
        "vlan-servers"
        "vlan-mgmt"
        "vlan-trusted"
        "vlan-iot"
        "vlan-guest"
        "vlan-network"
      ];
      # Optional: Give untagged 'lan' an IP as a fallback management port
      address = [ "192.168.1.1/24" ];
    };

    "40-vlan-servers" = {
      matchConfig.Name = "vlan-servers";
      address = [ "10.0.10.1/24" ];
    };

    "40-vlan-mgmt" = {
      matchConfig.Name = "vlan-mgmt";
      address = [ "10.0.11.1/24" ];
    };

    "40-vlan-trusted" = {
      matchConfig.Name = "vlan-trusted";
      address = [ "10.0.20.1/24" ];
    };

    "40-vlan-iot" = {
      matchConfig.Name = "vlan-iot";
      address = [ "10.0.30.1/24" ];
    };

    "40-vlan-guest" = {
      matchConfig.Name = "vlan-guest";
      address = [ "10.0.40.1/24" ];
    };

    "40-vlan-network" = {
      matchConfig.Name = "vlan-network";
      address = [ "10.0.99.1/24" ];
    };
  };
}