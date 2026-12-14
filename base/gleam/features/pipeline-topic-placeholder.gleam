pub fn subtract(left: Int, right: Int) -> Int {
  left - right
}

pub fn remaining_from(amount: Int) -> Int {
  amount
  |> subtract(100, _)
}

pub fn demo() -> #(Int, Int) {
  #(remaining_from(10), remaining_from(35))
}
