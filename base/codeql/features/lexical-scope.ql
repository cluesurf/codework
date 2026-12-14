int base() { result = 10 }

bindingset[x]
int addBase(int x) {
  result = x + base()
}

from int localBase, int total
where
  localBase = 100 and
  total = addBase(5)
select total, localBase
