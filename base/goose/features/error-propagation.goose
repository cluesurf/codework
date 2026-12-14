import fmt;

enum PortResult { Ok(i32), Err(u8[:]) }

fn parsePort(raw: u8[:]) -> PortResult {
    let value, ok = fmt.try_parse_i32(raw);
    if !ok || value < 1 || value > 65535 { return PortResult.Err("invalid_port"); }
    return PortResult.Ok(value);
}

fn checkPrivileged(port: i32) -> PortResult {
    if port < 1024 { return PortResult.Err("privileged_port"); }
    return PortResult.Ok(port);
}

fn resolvePort(raw: u8[:]) -> PortResult {
    return match parsePort(raw) {
        PortResult.Err(msg) => PortResult.Err(msg),
        PortResult.Ok(port) => checkPrivileged(port),
    };
}
