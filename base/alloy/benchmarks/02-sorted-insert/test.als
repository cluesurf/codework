module test

open code

assert insertPreservesSorted {
  all s, r: seq Int, key: Int |
    sortedInsert[s, key, r] implies isSorted[r]
}

assert insertPreservesMembership {
  all s, r: seq Int, key: Int |
    sortedInsert[s, key, r] implies preservesMembership[s, key, r]
}

check insertPreservesSorted for 4 Int, 4 seq
check insertPreservesMembership for 4 Int, 4 seq
