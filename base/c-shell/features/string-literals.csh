#!/bin/csh -f
set greeting = 'Hello, "world"\n'
printf "%b" "$greeting"
set byteCount = `printf "%b" "$greeting" | wc -c`
echo "bytes=$byteCount"
