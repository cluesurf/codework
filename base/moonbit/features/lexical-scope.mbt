let base : Int = 10

fn add_base(x : Int) -> Int {
  x + base
}

fn call_with_shadow() -> Int {
  let base = 100
  ignore(base)
  add_base(5)
}

fn main {
  println(call_with_shadow())
}
