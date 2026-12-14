#!/usr/bin/env bash

right_assoc=$(( 2 ** 3 ** 2 ))
unary_minus_power=$(( -2 ** 2 ))
negated_power=$(( -(2 ** 2) ))

printf '2**3**2=%d -2**2=%d -(2**2)=%d\n' "$right_assoc" "$unary_minus_power" "$negated_power"
