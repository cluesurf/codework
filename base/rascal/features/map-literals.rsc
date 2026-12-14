module MapLiterals

int httpsPort() {
    map[str, int] ports = ("http": 80, "https": 443, "ssh": 22);
    return ports["https"];
}
