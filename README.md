# Secret Knock — port knocking examples

Server-side examples for port knocking: **knockd** sequences, **fwknop** Single Packet Authorization,
**MikroTik RouterOS** knocks by port and by ping size, and commands to watch a knock arrive. Each file is the
example shown on [secretknock.app](https://secretknock.app/en/), where the guides explain it line by line.

| Folder | What | Guide |
|---|---|---|
| [`knockd/`](knockd/) | Timed SSH, open/close pair, one-time sequences, nftables set, default-drop SSH | [knockd.conf examples](https://secretknock.app/en/knockd-conf-examples/) |
| [`fwknop/`](fwknop/) | access.conf, fwknopd.conf, SPA over HTTP, default-drop SSH, client test | [fwknop server setup](https://secretknock.app/en/fwknop-server-setup/) |
| [`mikrotik/`](mikrotik/) | Address-list port knock and ICMP packet-size knock for Winbox | [MikroTik port knocking](https://secretknock.app/en/mikrotik-port-knocking/) |
| [`ufw/`](ufw/) | knockd with ufw on Ubuntu and Debian | [Port knocking with ufw](https://secretknock.app/en/port-knocking-ufw/) |
| [`docker/`](docker/) | Close a port that Docker publishes, open it with a knock | [Docker and web panels](https://secretknock.app/en/port-knocking-docker/) |
| [`client/`](client/) | Knock from a terminal, and with every ssh | [Knock from the command line](https://secretknock.app/en/port-knock-command-line/) |
| [`troubleshooting/`](troubleshooting/) | journalctl, tcpdump and fwknopd in the foreground | [Why a knock does not open](https://secretknock.app/en/why-port-knocking-fails/) |

**Close the port for everyone else, or a knock protects nothing.** The knockd and fwknop examples add an exception
for one address; SSH stays open to the internet until the firewall drops port 22 for all other addresses, over IPv4
and IPv6, after a reboot too. `iptables-drop-ssh.sh` (in both folders) does that for iptables on Debian and Ubuntu,
`knockd/ssh-nftables.nft` for nftables. Use one of the two, not both. fwknopd works over IPv4 only.

**Choose your own ports and generate your own keys.** Ports in these files are placeholders; reusing published
sequences defeats the point. Keep an SSH session open while you change a firewall, and test from a second one.

## Knocking from iPhone, iPad, Mac and Apple Watch

[Secret Knock](https://secretknock.app/en/) sends these knocks from Apple devices — knockd sequences, fwknop SPA over UDP or HTTP,
ping-size knocks and DrayTek Vigor TOTP knocks — checks that the port answers and opens your SSH app.
Its editor shows the same knock as a terminal command, so you can compare it with these examples.

## Issues and contributions

Found a mistake, or have an example for another firewall? Open an issue or a pull request.

---

Made by [mobilComm Ltd](https://www.mobilcomm-group.cz). Examples are dedicated to the public domain (CC0 1.0).
