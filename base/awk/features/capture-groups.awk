# Capture groups in AWK are provided by GNU AWK (gawk) via gensub().
function reformat(isoDate) {
  return gensub(/^([0-9]{4})-([0-9]{2})-([0-9]{2})$/, "\\2/\\3/\\1", 1, isoDate)
}

BEGIN {
  print reformat("2026-12-13")
  print reformat("1999-01-05")
}
