fn lookup_https() -> int {
    let ports = {
        "http": 80,
        "https": 443,
        "ssh": 22,
    };
    return ports["https"];
}
