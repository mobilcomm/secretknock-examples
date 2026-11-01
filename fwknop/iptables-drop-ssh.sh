#!/bin/sh
# Secret Knock example — https://secretknock.app/en/fwknop-server-setup/
# Choose your own ports and keys.

sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
sudo iptables -A INPUT -p tcp --dport 22 -j DROP
