#!/bin/sh
# Secret Knock example — https://secretknock.app/en/port-knocking-ufw/
# Choose your own ports and keys.

# Keep this SSH session open, and have the provider's console at hand.
sudo apt install ufw knockd
sudo ufw allow OpenSSH         # for now, so that you do not lock yourself out
sudo ufw allow 80,443/tcp      # your public services, if you have any
sudo ufw default deny incoming
sudo ufw enable

# Write /etc/knockd.conf (below), and name the interface knockd listens on in
# /etc/default/knockd, for example KNOCKD_OPTS="-i eth0". Then:
sudo systemctl enable knockd
sudo systemctl restart knockd

# Knock, and watch the rule with your address appear and go away again:
sudo ufw status numbered

# Both happened? Close SSH for everyone else, over IPv4 and IPv6:
sudo ufw delete allow OpenSSH
# Then knock and log in from a second terminal, before you close this one.
