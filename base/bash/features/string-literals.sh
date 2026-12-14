#!/usr/bin/env bash

greeting=$'Hello, "world"\n'

printf 'length=%d\n' "${#greeting}"
printf '%s' "$greeting"
