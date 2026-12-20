_: {
  services.kea.dhcp4.settings = {
    interfaces-config.interfaces = [ "vlan-iot" ];
    subnet4 = [
      {
        id = 30;
        subnet = "10.30.0.1/24";
        reservations = [
          {
              hw-address = "00:11:22:33:44:55";
              ip-address = "10.30.0.2";
              hostname = "iot-device";
          }
        ];
      }
    ];
  };
}