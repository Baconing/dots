_: {
  systemd.network.netdevs = {
    "20-vlan-servers" = {
      netdevConfig = {
        Kind = "vlan";
        Name = "vlan-servers";
      };
      vlanConfig.Id = 10;
    };

    "20-vlan-mgmt" = {
      netdevConfig = {
        Kind = "vlan";
        Name = "vlan-mgmt";
      };
      vlanConfig.Id = 11;
    };

    "20-vlan-trusted" = {
      netdevConfig = {
        Kind = "vlan";
        Name = "vlan-trusted";
      };
      vlanConfig.Id = 20;
    };

    "20-vlan-iot" = {
      netdevConfig = {
        Kind = "vlan";
        Name = "vlan-iot";
      };
      vlanConfig.Id = 30;
    };

    "20-vlan-guest" = {
      netdevConfig = {
        Kind = "vlan";
        Name = "vlan-guest";
      };
      vlanConfig.Id = 40;
    };

    "20-vlan-network" = {
      netdevConfig = {
        Kind = "vlan";
        Name = "vlan-network";
      };
      vlanConfig.Id = 99;
    };
  };
}