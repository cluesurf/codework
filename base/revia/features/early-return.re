re 0.1 compact
unit @search

fn @first_even(%nums: list<int>) -> int {
  for %n in %nums {
    if %n % 2 == 0 {
      return %n
    }
  }
  return -1
}

fn @demo() -> int {
  return @first_even([3, 7, 4, 8])
}
