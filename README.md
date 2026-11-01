# Secret Knock — port knocking examples

Working server-side examples for port knocking: **knockd** sequences, **fwknop** Single Packet Authorization,
**MikroTik RouterOS** knocks by port and by ping size, and commands to watch a knock arrive. Each file is the
example shown on [secretknock.app](https://secretknock.app/en/), where the guides explain it line by line.

| Folder | What | Guide |
|---|---|---|
| [`knockd/`](knockd/) | Timed SSH, open/close pair, one-time sequences, nftables set | [knockd.conf examples](https://secretknock.app/en/knockd-conf-examples/) |
| [`fwknop/`](fwknop/) | access.conf, fwknopd.conf, SPA over HTTP, default-drop SSH, client test | [fwknop server setup](https://secretknock.app/en/fwknop-server-setup/) |
| [`mikrotik/`](mikrotik/) | Address-list port knock and ICMP packet-size knock for Winbox | [MikroTik port knocking](https://secretknock.app/en/mikrotik-port-knocking/) |
| [`troubleshooting/`](troubleshooting/) | journalctl, tcpdump and fwknopd in the foreground | [Why a knock does not open](https://secretknock.app/en/why-port-knocking-fails/) |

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
