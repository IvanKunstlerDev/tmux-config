#!/bin/bash

COMMAND=$1

case "$COMMAND" in
nvim | vim | vi)
    echo " #W"
    ;;
python | python3)
    echo " #W"
    ;;
lazygit)
    echo "󰊢 #W"
    ;;
node)
    echo "󰎙 #W"
    ;;
ssh)
    echo "󰌘 #W"
    ;;
man)
    echo "󰈙 #W"
    ;;
bun)
    echo " #W"
    ;;
*)
    echo " #W"
    ;;
esac
