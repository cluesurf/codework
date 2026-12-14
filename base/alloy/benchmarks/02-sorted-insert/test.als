module test

open code

one sig Case {
  before: seq Int,
  after: seq Int,
  key: Int
}

assert insertPreservesSorted {
  sortedInsert[Case.before, Case.key, Case.after] implies isSorted[Case.after]
}

assert insertPreservesMembership {
  sortedInsert[Case.before, Case.key, Case.after] implies preservesMembership[Case.before, Case.key, Case.after]
}

check insertPreservesSorted for 4 Int, 4 seq
check insertPreservesMembership for 4 Int, 4 seq
