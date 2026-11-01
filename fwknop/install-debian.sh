#!/bin/sh
# Secret Knock example — https://secretknock.app/en/fwknop-server-setup/
# Choose your own ports and keys.

sudo apt install fwknop-server fwknop-client
fwknop --key-gen          # prints KEY_BASE64 and HMAC_KEY_BASE64
