import gleam/yielder

pub fn odd_square_sum(numbers: List(Int)) -> Int {
  numbers
  |> yielder.from_list
  |> yielder.filter(fn(n) { n % 2 != 0 })
  |> yielder.map(fn(n) { n * n })
  |> yielder.fold(0, fn(total, value) { total + value })
}

pub fn demo() -> Int {
  odd_square_sum([1, 2, 3, 4, 5])
}
