# Filter benchmark records with status == pass and median_microseconds < 50000
awk -F '\t' '$3 == "pass" && ($4 + 0) < 50000 { printf "%s\t%s\t%d\n", $1, $2, $4 + 0 }'
