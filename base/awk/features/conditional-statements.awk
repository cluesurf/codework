function record_sign(n, entries,    count) {
  count = length(entries) + 1
  if (n > 0) {
    entries[count] = "pos"
  } else if (n == 0) {
    entries[count] = "zero"
  } else {
    entries[count] = "neg"
  }
}

BEGIN {
  record_sign(4, entries)
  record_sign(0, entries)
  record_sign(-9, entries)
  for (i = 1; i <= length(entries); i++) {
    print entries[i]
  }
}
