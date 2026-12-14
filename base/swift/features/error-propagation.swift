enum PortError: Error {
    case invalid
    case privileged
}

func parsePort(_ raw: String) throws(PortError) -> Int {
    guard let port = Int(raw) else { throw .invalid }
    return port
}

func checkPrivileged(_ port: Int) throws(PortError) -> Int {
    if port < 1024 { throw .privileged }
    return port
}

func openPort(_ raw: String) throws(PortError) -> Int {
    let port = try parsePort(raw)
    return try checkPrivileged(port)
}

print((try? openPort("8080")) ?? -1)
print((try? openPort("80")) ?? -1)
