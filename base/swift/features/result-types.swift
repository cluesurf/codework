enum PortError: Error {
    case invalidPort
    case outOfRange
}

func parsePort(_ text: String) -> Result<Int, PortError> {
    guard let port = Int(text) else {
        return .failure(.invalidPort)
    }
    guard (1...65535).contains(port) else {
        return .failure(.outOfRange)
    }
    return .success(port)
}

for raw in ["8080", "0", "abc"] {
    print("\(raw) -> \(parsePort(raw))")
}
