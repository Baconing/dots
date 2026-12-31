{
  config,
  hostname,
  inputs,
  lib,
  clusterRole,
  template,
  ...
}:
{
  imports = [
    inputs.nixos-hardware.nixosModules.common-cpu-intel
    inputs.nixos-hardware.nixosModules.common-gpu-intel
    inputs.nixos-hardware.nixosModules.common-pc-ssd
  ];

  homelab.services.kubernetes.netDev = "eno1";

  boot.kernelModules = [
    "coretemp"
    "it87"
    "jc42"
  ];
}
