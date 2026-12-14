predicate item(int n) {
  n = 1 or n = 2 or n = 3
}

select sum(int n | item(n) | n * 2)
