predicate edge(int src, int dst) {
  src = 1 and dst = 2 or
  src = 2 and dst = 3 or
  src = 3 and dst = 4
}

predicate path(int x, int z) {
  edge(x, z)
  or
  exists(int y | path(x, y) and edge(y, z))
}

from int target
where path(1, target)
select 1, target
