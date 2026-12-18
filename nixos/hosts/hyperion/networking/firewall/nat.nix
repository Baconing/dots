_: {
    networking.nat = {
        enable = true;
        externalInterface = "wan";
        internalInterfaces = [
          "lan"
          "vlan-servers"
          "vlan-mgmt"
          "vlan-trusted"
          "vlan-iot"
          "vlan-guest"
          "vlan-network"
        ];
    }
}