import std.fmt;

enum PortError { Empty, OutOfRange }

fn parse_port(text: string): i32!PortError {
    if text.len() == 0 { throw PortError.Empty; }
    const parsed: ?i64 = std.fmt.parse_i64(text);
    if parsed == none || parsed! < 1 || parsed! > 65535 { throw PortError.OutOfRange; }
    return parsed! as i32;
}

fn describe_port(raw: string): string {
    const port: i32 = parse_port(raw) catch |err| {
        switch err {
            case PortError.Empty: return "empty";
            case PortError.OutOfRange: return "out_of_range";
        }
    };
    return std.fmt.format("port:{}", port);
}
