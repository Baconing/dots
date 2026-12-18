_: {
  services.kea.dhcp4.settings = {
    interfaces-config.interfaces = [ "vlan-trusted" ];
    subnet4 = [
      {
        id = 20;
        subnet = "10.20.0.1/24";
        reservations = [
          {
              hw-address = "00:11:22:33:44:55";
              ip-address = "10.20.0.2";
              hostname = "trusted-device";
          }
        ];
      }
    ];
  };
}