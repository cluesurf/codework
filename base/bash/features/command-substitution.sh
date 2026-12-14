#!/usr/bin/env bash

word=$(echo hello)
greeting="Greeting: ${word}"

printf '%s\n' "$greeting"
