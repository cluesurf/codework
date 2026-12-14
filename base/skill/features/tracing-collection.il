; Reachable chain survives gc() while cyclic orphan list is reclaimed
let((head orphanA orphanB)
  head = list("head" list("middle" list("tail")))
  orphanA = list("a" nil)
  orphanB = list("b" orphanA)
  rplacd(orphanA list(orphanB))
  orphanA = nil
  orphanB = nil
  gc()
  printf("%L\n" head)
)
