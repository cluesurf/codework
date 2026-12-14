predicate full(int idx, int val) {
  idx = 0 and val = 1 or idx = 1 and val = 2 or
  idx = 2 and val = 3 or idx = 3 and val = 4
}

predicate prefix(int idx, int val) {
  idx = 0 and val = 1 or idx = 1 and val = 2
}

from int idx, int targetVal
where full(idx, targetVal) and not prefix(idx, targetVal)
select idx - 2 as offset, targetVal order by offset
