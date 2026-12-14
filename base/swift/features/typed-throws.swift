enum PortError: Error {
    case empty
    case outOfRange
}

func parsePort(_ text: String) throws(PortError) -> Int {
    guard !text.isEmpty else { throw .empty }
    guard let port = Int(text), (1...65535).contains(port) else {
        throw .outOfRange
    }
    return port
}

do {
    print(try parsePort("8080"))
    print(try parsePort(""))
} catch {
    switch error {
    case .empty: print("empty")
    case .outOfRange: print("out of range")
    }
}
