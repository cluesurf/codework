fn record_ping() -> Unit {
  ()
}

fn verify_unit() -> Bool {
  let done = record_ping()
  done == ()
}

fn main {
  println(verify_unit())
}
