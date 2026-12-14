port_outcome := struct:
    Ok : logic = false
    Port : int = 0
    Error : string = ""

ParsePort(Raw : string)<decides><transacts> : int =
    case (Raw):
        "8080" => 8080
        "80" => 80
        _ => false?

CheckPrivileged(Port : int)<decides><transacts> : int =
    Port >= 1024
    Port

OpenPort(Raw : string) : port_outcome =
    if (Parsed := ParsePort[Raw]):
        if (Allowed := CheckPrivileged[Parsed]):
            port_outcome{Ok := true, Port := Allowed}
        else:
            port_outcome{Ok := false, Error := "privileged port"}
    else:
        port_outcome{Ok := false, Error := "invalid port"}
