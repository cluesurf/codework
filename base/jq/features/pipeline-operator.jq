def trim:
  gsub("^\\s+|\\s+$"; "");

def capitalize:
  (.[0:1] | ascii_upcase) + (.[1:] | ascii_downcase);

" ada lovelace "
| trim
| split(" ")
| map(capitalize)
| join(" ")
