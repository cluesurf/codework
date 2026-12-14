#!/usr/bin/env bash

expression="6 * 7"
eval "result=\$(( ${expression} ))"

printf '%d\n' "$result"
