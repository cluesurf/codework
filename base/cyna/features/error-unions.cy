import std.fmt;

enum PortError {
    InvalidPort,
    OutOfRange,
}

fn parse_port(text: string): u16!PortError {
    const parsed: ?i64 = std.fmt.parse_i64(text);
    if parsed == none {
        throw PortError.InvalidPort;
    }
    const value: i64 = parsed!;
    if value < 1 || value > 65535 {
        throw PortError.OutOfRange;
    }
    return value as u16;
}
