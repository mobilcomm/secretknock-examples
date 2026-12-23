# Secret Knock example — https://secretknock.app/en/mikrotik-port-knocking/
# Choose your own ports and keys.

# Rules added here go to the end of the list: move them to the top, also above the
# rules that accept ICMP and established connections. The second ping of a knock
# already counts as established.
/ip firewall filter
add chain=input protocol=icmp icmp-options=8:0 src-address-list=!ping-block action=jump jump-target=ping-knock
add chain=input connection-state=established,related action=accept comment="open sessions stay open"
add chain=input protocol=tcp dst-port=8291 src-address-list=knocked action=accept comment="Winbox after the knock"
add chain=input protocol=tcp dst-port=8291 action=drop comment="Winbox for everyone else"

# The knock, last step first.
add chain=ping-knock packet-size=308 src-address-list=ping-1 \
    action=add-src-to-address-list address-list=knocked address-list-timeout=1m comment="ping 280 bytes of data"
add chain=ping-knock packet-size=128 \
    action=add-src-to-address-list address-list=ping-1 address-list-timeout=10s comment="ping 100 bytes of data"

# Any other size blocks the source from knocking for a minute. An ordinary ping
# (60 to 84 bytes) does not.
add chain=ping-knock packet-size=128 action=return
add chain=ping-knock packet-size=308 action=return
add chain=ping-knock packet-size=60-84 action=return
add chain=ping-knock action=add-src-to-address-list address-list=ping-block address-list-timeout=1m

# IPv6 has its own rules. Close Winbox there, above every rule that accepts input traffic:
/ipv6 firewall filter
add chain=input protocol=tcp dst-port=8291 action=drop comment="no Winbox over IPv6"
