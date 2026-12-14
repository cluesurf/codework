# AWK uses the $ sigil for record fields ($0, $1, $fieldIndex), distinct from variables.
function summarizeSigils(    fieldIndex, scores, meta) {
  $1 = 2
  fieldIndex = 1
  scores[1] = 10
  scores[2] = 20
  meta["active"] = 1
  return meta["active"] ? ($fieldIndex + length(scores)) : 0
}

BEGIN {
  print summarizeSigils()
}
