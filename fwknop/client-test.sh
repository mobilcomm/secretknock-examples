#!/bin/sh
# Secret Knock example — https://secretknock.app/en/fwknop-server-setup/

# from another machine: request SSH for the address the server sees (-R)
fwknop -A tcp/22 -R -D server.example.com \
    --key-base64-rijndael "<KEY_BASE64>" --key-base64-hmac "<HMAC_KEY_BASE64>"
ssh user@server.example.com
