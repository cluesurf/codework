#!/usr/bin/env bash

# Feed two expressions into a live Bash shell session
bash <<'EOF'
x=21
printf '%d\n' $(( x * 2 ))
EOF
