// All logic variables are immutable single-assignment bindings.
from int base, int next, int counter
where
  base = 10 and
  next = base + 5 and
  counter = 0 + 1 + 1
select base, next, counter
