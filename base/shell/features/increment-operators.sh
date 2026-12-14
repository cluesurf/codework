#!/usr/bin/env bash

counter=5
(( before = counter++ ))
(( after = ++counter ))

printf 'before=%s after=%s counter=%s\n' "$before" "$after" "$counter"
