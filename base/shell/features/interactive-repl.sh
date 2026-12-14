#!/bin/sh
# Interactive shell session keeps bindings alive across prompts.

sh <<'EOF'
x=21
printf '%s\n' $((x * 2))
EOF
