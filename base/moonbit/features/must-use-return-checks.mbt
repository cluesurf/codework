fn save_record(id : Int) -> Result[Bool, String] {
  if id > 0 {
    Ok(true)
  } else {
    Err("invalid id")
  }
}

fn main {
  // Bare `save_record(1)` fails with E4139: non-Unit expression cannot be implicitly ignored.
  let status = save_record(1)
  ignore(save_record(2))
  println(status)
}
