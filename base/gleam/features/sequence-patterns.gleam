import gleam/list

pub fn ends_sum(items: List(Int)) -> Int {
  case items {
    [] -> 0
    [only] -> only
    [first, ..rest] ->
      case list.last(rest) {
        Ok(last) -> first + last
        Error(_) -> first
      }
  }
}

pub fn demo() -> #(Int, Int, Int) {
  #(ends_sum([10, 20, 30, 5]), ends_sum([9]), ends_sum([]))
}
