#!/usr/bin/env ksh
typeset -A scores=([ada]=95 [lin]=88 [sam]=91)
scores[lin]=92
print "${scores[lin]}"
