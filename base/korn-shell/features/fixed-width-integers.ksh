#!/usr/bin/env ksh
typeset -s -i small=127
typeset -s -u -i port=65535
typeset -l -i counter=1000000000000

printf 'small=%d (2-byte short) port=%u (2-byte ushort) counter=%lld (8-byte long)\n' \
    "$small" "$port" "$counter"
