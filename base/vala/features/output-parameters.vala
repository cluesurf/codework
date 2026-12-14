bool try_parse_port (string text, out int port) {
    int parsed;
    if (int.try_parse (text, out parsed) && parsed > 0 && parsed <= 65535) {
        port = parsed;
        return true;
    }
    port = 0;
    return false;
}

void main () {
    int port;
    bool valid_ok = try_parse_port ("8080", out port);
    print ("%s %d\n", valid_ok.to_string (), port);

    bool invalid_ok = try_parse_port ("abc", out port);
    print ("%s %d\n", invalid_ok.to_string (), port);
}
