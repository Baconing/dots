_: {
    imports = [
        ./firewall

        ./interfaces.nix
        ./network.nix
        ./sysctl.nix
        ./vlans.nix
    ];

    networking.useNetworkd = true;
    systemd.network.enable = true;
}