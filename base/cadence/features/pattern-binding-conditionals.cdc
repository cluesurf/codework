access(all) fun formatPort(_ port: Int?): String {
    if let unwrapped = port {
        return ":\(unwrapped)"
    } else {
        return "default"
    }
}

access(all) fun main(): [String] {
    return [formatPort(8080), formatPort(nil)]
}
