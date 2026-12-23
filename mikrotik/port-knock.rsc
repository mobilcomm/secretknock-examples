# Secret Knock example — https://secretknock.app/en/mikrotik-port-knocking/
# Choose your own ports and keys.

# Rules added here go to the end of the list: move the four input rules to the
# top, in this order, also above rules that accept input traffic from your own network.
/ip firewall filter
add chain=input connection-state=established,related action=accept comment="open sessions stay open"
add chain=input protocol=tcp dst-port=8291 src-address-list=knocked action=accept comment="Winbox after the knock"
add chain=input src-address-list=!knock-block action=jump jump-target=knock comment="blocked sources cannot knock"
add chain=input protocol=tcp dst-port=8291 action=drop comment="Winbox for everyone else, also at home"

# The knock, last step first.
add chain=knock protocol=udp dst-port=6133 src-address-list=knock-2 \
    action=add-src-to-address-list address-list=knocked address-list-timeout=1m comment="knock 3"
add chain=knock protocol=tcp dst-port=5822 src-address-list=knock-1 \
    action=add-src-to-address-list address-list=knock-2 address-list-timeout=10s comment="knock 2"
add chain=knock protocol=tcp dst-port=4311 \
    action=add-src-to-address-list address-list=knock-1 address-list-timeout=10s comment="knock 1"

# Any other port blocks the source from knocking for a minute, so a scan of all
# ports does not open Winbox. Add the ports of services your router offers, such
# as a VPN, to the two "return" rules. Only the internet side is watched: devices
# at home send DNS and DHCP to the router all the time. WAN is the interface list
# of the default configuration; use your own name if it differs.
add chain=knock protocol=tcp dst-port=4311,5822,8291 action=return
add chain=knock protocol=udp dst-port=6133 action=return
add chain=knock in-interface-list=WAN protocol=tcp \
    action=add-src-to-address-list address-list=knock-block address-list-timeout=1m
add chain=knock in-interface-list=WAN protocol=udp \
    action=add-src-to-address-list address-list=knock-block address-list-timeout=1m

# IPv6 has its own rules. Close Winbox there, above every rule that accepts input traffic:
/ipv6 firewall filter
add chain=input protocol=tcp dst-port=8291 action=drop comment="no Winbox over IPv6"
