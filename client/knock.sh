#!/bin/sh
# Secret Knock example — https://secretknock.app/en/port-knock-command-line/
# Choose your own ports and keys.

# Debian, Ubuntu: the client comes with the knockd package. macOS: brew install knock
# -d 100 waits 100 ms between the steps, -4 stays on IPv4
knock -4 -v -d 100 server.example.com 7311:tcp 8822:tcp 9133:udp

# Did it open? (macOS: -G 3 in place of -w 3)
nc -4 -vz -w 3 server.example.com 22
