_: {
  services.kea.dhcp4.settings = {
    interfaces-config.interfaces = [ "vlan-mgmt" ];
    subnet4 = [
      {
        id = 11;
        subnet = "10.11.0.1/24";
        reservations = [
          {
              hw-address = "00:11:22:33:44:55";
              ip-address = "10.11.0.2";
              hostname = "mgmt-device";
          }
        ];
      }
    ];
  };
}