_: {
  services.kea.dhcp4.settings = {
    interfaces-config.interfaces = [ "vlan-servers" ];
    subnet4 = [
      {
        id = 10;
        subnet = "10.10.0.1/24";
        reservations = [
          {
              hw-address = "00:11:22:33:44:55";
              ip-address = "10.10.0.2";
              hostname = "servers-device";
          }
        ];
      }
    ];
  };
}