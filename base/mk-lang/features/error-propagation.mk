error InvalidPort
error PrivilegedPort

type EndpointError = InvalidPort | PrivilegedPort

ParsePort(raw: str): InvalidPort!u16 {
    n := raw.ParseInt() else { fail InvalidPort }
    if n < 1 || n > 65535 {
        fail InvalidPort
    }
    return Cast[u16](n)
}

CheckPrivileged(port: u16): PrivilegedPort!u16 {
    if port < 1024 {
        fail PrivilegedPort
    }
    return port
}

OpenEndpoint(raw: str): EndpointError!u16 {
    port := try ParsePort(raw)
    return try CheckPrivileged(port)
}
