#!/bin/sh
# Secret Knock example — https://secretknock.app/en/knockd-conf-examples/
# Choose your own ports and keys.

# Set up knockd or fwknopd first. Keep this SSH session open, and have the
# provider's console at hand.
#
# "sudo ufw status" says active? Then do not run the commands below: apt would
# remove ufw. Instead delete every rule that allows SSH, for IPv4 and IPv6; ufw
# keeps that after a reboot:
#   sudo ufw status numbered
#   sudo ufw delete <number>

# 1. Stop the knock daemon, so that no rule of its own is saved in step 3.
sudo systemctl stop knockd fwknop-server
sudo apt install iptables-persistent

# 2. Open sessions stay, new connections to SSH are dropped. At the top, so an
#    older ACCEPT rule does not win.
for ipt in iptables ip6tables; do
    sudo $ipt -I INPUT 1 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
    sudo $ipt -I INPUT 2 -p tcp --dport 22 -j DROP
done

# 3. Load the same rules after every reboot.
sudo netfilter-persistent save

# 4. Start the daemon now and after every reboot; its rule goes above the DROP.
#    Without it nobody gets in. You have one of the two, the other one gives a
#    harmless error.
for daemon in knockd fwknop-server; do
    sudo systemctl enable --now $daemon
done

# 5. From another machine, without a knock, both must time out:
#   nc -4 -vz -w 5 server.example.com 22
#   nc -6 -vz -w 5 server.example.com 22
