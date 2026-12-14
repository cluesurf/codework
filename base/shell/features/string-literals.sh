#!/usr/bin/env bash

greeting=$'Hello, "world"\n'
printf '%s' "$greeting"
printf 'length: %s\n' "${#greeting}"
