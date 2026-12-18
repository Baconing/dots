_: {
  services.kea.dhcp4.settings = {
    interfaces-config.interfaces = [ "vlan-network" ];
    subnet4 = [
      {
        id = 99;
        subnet = "10.99.0.1/24";
        reservations = [
          {
              hw-address = "00:11:22:33:44:55";
              ip-address = "10.99.0.2";
              hostname = "network-device";
          }
        ];
      }
    ];
  };
}