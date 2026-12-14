func formatPort(_ port: Int?) -> String {
    if let port {
        return ":\(port)"
    }
    return "default"
}

print(formatPort(8080))
print(formatPort(nil))
