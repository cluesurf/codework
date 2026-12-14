int total = g.inject(1, 2, 3, 4, 5)
    .filter { (it.get() as int) % 2 != 0 }
    .map { int n = it.get() as int; n * n }
    .sum()
    .next() as int

assert total == 35
