# AWK automatically manages and reclaims unreferenced strings and array storage.
BEGIN {
  chain["head"] = "middle"
  chain["middle"] = "tail"

  orphan["a"] = "b"
  orphan["b"] = "a"

  delete orphan

  print chain[chain["head"]]
  print length(orphan)
}
