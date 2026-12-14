predicate next(string a, string b) {
  a = "A" and b = "B" or
  a = "B" and b = "C" or
  a = "C" and b = "D"
}

predicate hasCycle() {
  exists(string n | next+(n, n))
}

from string target
where next+("A", target) and not hasCycle()
select target
