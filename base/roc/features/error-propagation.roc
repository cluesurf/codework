module [parse_port, check_privileged, open_port]

parse_port : Str -> Result U16 Str
parse_port = |raw|
    Str.to_u16(raw)
    |> Result.map_err(|_| "invalid port")

check_privileged : U16 -> Result U16 Str
check_privileged = |port|
    if port < 1024 then
        Err("privileged port")
    else
        Ok(port)

open_port : Str -> Result U16 Str
open_port = |raw|
    port = parse_port(raw)?
    check_privileged(port)

expect open_port("8080") == Ok(8080)
expect open_port("80") == Err("privileged port")
