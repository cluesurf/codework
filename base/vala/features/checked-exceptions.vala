errordomain PortFormatError {
    INVALID
}

int read_port (string text) throws PortFormatError {
    int port;
    if (!int.try_parse (text, out port) || port < 1 || port > 65535) {
        throw new PortFormatError.INVALID (@"Invalid port: $text");
    }
    return port;
}

void main () {
    try {
        print ("%d\n", read_port ("8080"));
        print ("%d\n", read_port ("bad"));
    } catch (PortFormatError error) {
        print ("error: %s\n", error.message);
    }
}
