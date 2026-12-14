pub fn record_ping() -> Nil {
  Nil
}

pub fn verify_unit() -> Bool {
  let done = record_ping()
  done == Nil
}
