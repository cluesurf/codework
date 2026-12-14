#!/usr/bin/env bash

declare -A scores=([ada]=95 [lin]=88 [sam]=91)
scores[lin]=92

printf '%d\n' "${scores[lin]}"
