#!/bin/sh
set -eu

code_file="$1"

bap -i "$code_file" > /dev/null
printf "status=pass grammar=abnf file=%s\n" "$code_file"
