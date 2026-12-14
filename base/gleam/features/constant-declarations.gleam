pub const max_retries: Int = 3

pub fn total_attempts(extra: Int) -> Int {
  max_retries + extra
}

pub fn demo() -> Int {
  total_attempts(2)
}
