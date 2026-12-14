import std.fmt;

enum PortError { InvalidPort, OutOfRange, Privileged }

fn parse_port(raw: string): u16!PortError {
    const parsed: ?i64 = std.fmt.parse_i64(raw);
    if parsed == none { throw PortError.InvalidPort; }
    if parsed! < 1 || parsed! > 65535 { throw PortError.OutOfRange; }
    return parsed! as u16;
}

fn check_privileged(port: u16): u16!PortError {
    if port < 1024 { throw PortError.Privileged; }
    return port;
}

fn open_port(raw: string): u16!PortError {
    const port: u16 = parse_port(raw)!;
    return check_privileged(port)!;
}
