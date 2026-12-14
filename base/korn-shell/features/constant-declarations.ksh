#!/usr/bin/env ksh
readonly MAX_RETRIES=3

function total_attempts {
    print $(( MAX_RETRIES + $1 ))
}

total_attempts 2
