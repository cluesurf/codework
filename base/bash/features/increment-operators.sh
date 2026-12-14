#!/usr/bin/env bash

counter=5
before=$(( counter++ ))
after=$(( ++counter ))

printf 'before=%d after=%d counter=%d\n' "$before" "$after" "$counter"
