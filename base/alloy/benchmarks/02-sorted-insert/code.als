module code

pred isSorted[s: seq Int] {
  all i: s.inds | i.add[1] in s.inds implies s[i] <= s[i.add[1]]
}

fun countOf[s: seq Int, value: Int]: Int {
  #{ i: s.inds | s[i] = value }
}

pred sortedInsert[s: seq Int, key: Int, result: seq Int] {
  isSorted[s]
  #result = (#s).add[1]
  some pos: result.inds {
    result[pos] = key
    all i: s.inds | i < pos implies (result[i] = s[i] and s[i] <= key)
    all i: s.inds | i >= pos implies (result[i.add[1]] = s[i] and key <= s[i])
  }
}

pred preservesMembership[s: seq Int, key: Int, result: seq Int] {
  all v: Int |
    v = key implies
      countOf[result, v] = countOf[s, v].add[1]
    else
      countOf[result, v] = countOf[s, v]
}
