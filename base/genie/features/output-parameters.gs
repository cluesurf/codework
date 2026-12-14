[indent=4]

def try_parse_port (text : string, out port : int) : bool
    parsed : int64 = 0
    if int64.try_parse (text, out parsed)
        port = (int) parsed
        return true
    port = 0
    return false

init
    port : int
    ok1 : bool = try_parse_port ("8080", out port)
    print ("%s %d", ok1.to_string (), port)
    ok2 : bool = try_parse_port ("abc", out port)
    print ("%s %d", ok2.to_string (), port)
