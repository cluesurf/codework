; makeTable provides string-keyed associative hash tables
let((scores)
  scores = makeTable('scores nil)
  scores["ada"] = 95
  scores["lin"] = 88
  scores["sam"] = 91
  scores["lin"] = 92
  printf("%d\n" scores["lin"])
)
