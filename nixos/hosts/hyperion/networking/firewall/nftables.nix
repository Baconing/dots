_: {
    networking.nftables.ruleset = ''
        table inet filter {
            chain input {
                type filter hook input priority 0; policy drop
                
                ct state established,related accept
                iif lo accept
                
                ip protocol icmp accept
                ip6 nexthdr icmpv6 accept

                iifname { "lan" "vlan-servers" "vlan-mgmt" "vlan-trusted" "vlan-iot" "vlan-guest" "vlan-network" } udp dport { 53, 67 } accept
                iifname { "lan" "vlan-trusted" "vlan-servers" "vlan-mgmt" "vlan-iot" "vlan-guest" "vlan-network" } tcp dport 53 accept

                iifname { "lan", "vlan-servers" "vlan-trusted" } tcp dport 22 accept
            }

            chain forward {
                type filter hook forward priority 0; policy drop

                ct state established,related accept

                iifname { "vlan-servers" "vlan-trusted" } accept

                iifname "vlan-servers" oifname "wan" accept

                iifname "vlan-iot" oifname "vlan-servers" accept
                iifname "vlan-guest" oifname "wan" accept
            }
        }
    '';
}