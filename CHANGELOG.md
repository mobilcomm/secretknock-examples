# Changelog

## 23.12.2026

### Features
- **ufw** — knockd opens SSH through ufw rules on Ubuntu and Debian (`ufw/`).
- **Docker** — close a port that Docker publishes and open it with a knock, for example in front of Home Assistant (`docker/`).
- **Client** — knock from a terminal with `knock` or `curl`, and with every `ssh` (`client/`).

Run with knockd 0.8: ufw 0.36.2 on Ubuntu 24.04 over IPv4 and IPv6; the Docker rules on the rule layout of Docker 26 rebuilt in a container, not with a Docker daemon; the client on Debian 13 and macOS 27.

### Fixes
- **The examples close SSH for everyone else over IPv4 and IPv6** — a knock adds an exception for one address; without a firewall that drops port 22 the port was open to everyone. `iptables-drop-ssh.sh` is in both folders and keeps its rules after a reboot; the nftables file has a set for each IP version. The knockd commands ending in `_6` run for knocks over IPv6.
- **Open and close with knockd** — a second knock left a rule behind, and a rule below the DROP kept the port shut; each knock now puts its rule on top again.
- **knockd with nftables** — a second knock starts the 30 seconds again.
- **MikroTik** — a scan of all ports or ping sizes no longer opens Winbox: a wrong one blocks the source for a minute.
- **fwknopd** — the Debian and Ubuntu packages listen on UDP 62201 and need it open; SPA over HTTP needs an fwknopd built with libpcap. The keys of the client test go into `~/.fwknoprc`.

Run on Debian 13 with knockd 0.8 (iptables and nftables, IPv4 and IPv6) and fwknopd 2.6.11 over UDP. The MikroTik rules were checked against a model of the firewall, not on a router; SPA over HTTP was not run.

## 1.11.2026

### Features
- **First set of examples** — knockd (timed SSH, open/close pair, one-time sequences, nftables set), fwknop (access.conf, fwknopd.conf, SPA over HTTP, default-drop SSH, client test), MikroTik RouterOS (port and ping-size knocks) and commands to watch a knock arrive; the same examples as the guides on secretknock.app, generated from one source.
