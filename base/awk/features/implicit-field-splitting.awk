# Run with: printf "Ada Eng 120\nBen Ops 95\n" | awk -f implicit-field-splitting.awk
{
  print $1 ":" $3
  total += $3
}

END {
  print total
}
