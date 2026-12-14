proc addFast(a, b: cint): cint =
  {.emit: """
  `result` = `a` + `b`;
  """.}

echo addFast(7, 5)
echo addFast(-3, 9)
