module [parse_port, sum_ports]

parse_port : Str -> Result U16 Str
parse_port = |raw|
    Str.to_u16(raw)
    |> Result.map_err(|_| "invalid port")

sum_ports : Str, Str -> Result U16 Str
sum_ports = |first, second|
    a = parse_port(first)?
    b = parse_port(second)?
    Ok(a + b)

expect sum_ports("8000", "80") == Ok(8080)
expect sum_ports("bad", "80") == Err("invalid port")
