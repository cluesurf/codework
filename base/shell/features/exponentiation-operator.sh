#!/usr/bin/env bash

right_assoc=$((2 ** 3 ** 2))
simple_power=$((3 ** 4))
# In Bash arithmetic, unary minus binds tighter than ** so (-2) ** 2 == 4.
unary_precedence=$((-2 ** 2))

printf '%s %s %s\n' "$right_assoc" "$simple_power" "$unary_precedence"
