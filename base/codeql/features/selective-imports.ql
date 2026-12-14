module Stats {
  bindingset[a, b]
  int min(int a, int b) { if a < b then result = a else result = b }
  bindingset[a, b]
  int max(int a, int b) { if a > b then result = a else result = b }
  private bindingset[x] int absVal(int x) { if x < 0 then result = -x else result = x }
}

import Stats

select min(3, 7), max(3, 7)
