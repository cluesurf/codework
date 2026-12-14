fun findCity[code: String]: lone String {
  code = "BKY" implies "Berkeley" else none
}

fun resolveCity[code: String]: String {
  let found = findCity[code] |
    some found implies found else "unknown"
}

pred checkOptional {
  resolveCity["BKY"] = "Berkeley"
  resolveCity["ZZZ"] = "unknown"
}

run checkOptional for 3
