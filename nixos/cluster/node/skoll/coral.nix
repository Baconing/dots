{ pkgs, ... }:
{
  boot.extraModulePackages = with pkgs; [
    gasket
  ];
  boot.kernelModules = [ "gasket" "apex" ];

  services.udev.extraRules = ''
    SUBSYSTEM=="apex", ATTRS{vendor}=="0x1ac1", ATTRS{device}=="0x089a", MODE="0660", GROUP="plugdev"
  '';
}