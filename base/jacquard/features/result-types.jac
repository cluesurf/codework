type Result(ok, err) = Ok(ok) | Err(err)

parsePort : (Text) ->{} Result(Int, Text)
parsePort(raw) = match int.parse(raw) {
  | Some(n) if n >= 1 && n <= 65535 -> Ok(n)
  | Some(_) -> Err("port out of range")
  | None -> Err("invalid integer")
}

valid = parsePort("8080")
invalid = parsePort("0")
