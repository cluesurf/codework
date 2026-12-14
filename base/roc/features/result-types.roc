module [parse_port]

parse_port : Str -> Result U16 Str
parse_port = |text|
    when Str.to_u16(text) is
        Ok(port) if port >= 1 -> Ok(port)
        Ok(_) -> Err("out of range")
        Err(_) -> Err("invalid port")

expect parse_port("8080") == Ok(8080)
expect parse_port("0") == Err("out of range")
expect parse_port("abc") == Err("invalid port")
