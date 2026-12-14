# Run with: printf "header\nSTART\nAda\nBen\nEND\nfooter\n" | awk -f range-patterns-across-records.awk
/START/, /END/ {
  print $0
}
