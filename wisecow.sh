#!/bin/bash

SRVPORT=4499

prerequisites() {
    command -v cowsay >/dev/null 2>&1 &&
    command -v fortune >/dev/null 2>&1 &&
    command -v nc >/dev/null 2>&1 || {
        echo "Install prerequisites."
        exit 1
    }
}

main() {
    prerequisites

    echo "Wisecow server running on port $SRVPORT"

    while true; do
        MOD=$(fortune | cowsay)
        BODY="<pre>${MOD}</pre>"
        LENGTH=$(printf '%s' "$BODY" | wc -c | tr -d ' ')

        {
            printf 'HTTP/1.1 200 OK\r\n'
            printf 'Content-Type: text/html; charset=utf-8\r\n'
            printf 'Content-Length: %s\r\n' "$LENGTH"
            printf 'Connection: close\r\n'
            printf '\r\n'
            printf '%s' "$BODY"
        } | nc -l -p "$SRVPORT" -q 1
    done
}

main
