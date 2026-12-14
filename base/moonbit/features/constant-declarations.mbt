const MAX_RETRIES : Int = 3

fn total_attempts(extra : Int) -> Int {
  MAX_RETRIES + extra
}

fn main {
  println(total_attempts(2))
}
