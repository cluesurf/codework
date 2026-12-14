fn add_ten_locally(amount : Int) -> Int {
  let mut local_copy = amount
  local_copy = local_copy + 10
  local_copy
}

fn main {
  let price = 50
  let adjusted = add_ten_locally(price)
  println("returned=\{adjusted} caller_price=\{price}")
}
