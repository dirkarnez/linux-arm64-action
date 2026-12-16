#!/bin/bash

export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" # linux, double confirmed

OS=$(uname -s)
ARCH=$(uname -m)
KERNEL=$(uname -r)

echo "User: $(whoami) UID: $(id -u) GID: $(id -g)"
   
echo "OS: $OS | Architecture: $ARCH | Kernel: $KERNEL"

if [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    echo "Running on 64-bit ARM"
fi

gcc main.c -o main && file ./main && ./main
