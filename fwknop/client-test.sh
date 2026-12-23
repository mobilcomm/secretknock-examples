#!/bin/sh
# Secret Knock example — https://secretknock.app/en/fwknop-server-setup/

# From another machine. The keys go into ~/.fwknoprc, not on the command line, where
# other users can see them. Add this with a text editor:
#
#   [myserver]
#   SPA_SERVER            server.example.com
#   SERVER_RESOLVE_IPV4   Y
#   ACCESS                tcp/22
#   RESOLVE_IP_HTTPS      Y
#   KEY_BASE64            <KEY_BASE64>
#   HMAC_KEY_BASE64       <HMAC_KEY_BASE64>
#   USE_HMAC              Y
#
# RESOLVE_IP_HTTPS (fwknop -R) puts your public address, as cipherdyne.org sees it,
# into the packet.
chmod 600 ~/.fwknoprc
fwknop -n myserver
ssh -4 user@server.example.com
