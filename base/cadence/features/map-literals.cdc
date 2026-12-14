access(all) fun lookupPort(_ service: String): Int {
    let ports: {String: Int} = {
        "http": 80,
        "https": 443,
        "ssh": 22
    }
    return ports[service] ?? 0
}

access(all) fun main(): [Int] {
    return [lookupPort("https"), lookupPort("ssh")]
}
