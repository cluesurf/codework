#!/usr/bin/env ksh
trace=()

function run_with_trace {
    trap 'trace+=(close)' EXIT
    trace+=(open)
    trace+=(work)
}

run_with_trace
print -- "${trace[@]}"
