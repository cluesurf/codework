#!/usr/bin/env bash
# ANSI-C quoting decodes BMP (\u) and astral (\U) code points (Bash 4.2+ / Zsh).

badge=$'\u03BB \U0001F680'
printf '%s\n' "$badge"
