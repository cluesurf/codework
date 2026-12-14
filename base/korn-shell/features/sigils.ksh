#!/usr/bin/env ksh
typeset -i count=2
scores=(10 20)
typeset -A meta=([active]=1)

print $(( $count + ${#scores[@]} ))
