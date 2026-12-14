errordomain PortError {
    EMPTY,
    OUT_OF_RANGE
}

int parse_port (string text) throws PortError {
    if (text.length == 0) {
        throw new PortError.EMPTY ("port is empty");
    }
    int port;
    if (!int.try_parse (text, out port) || port < 1 || port > 65535) {
        throw new PortError.OUT_OF_RANGE (@"port out of range: $text");
    }
    return port;
}

void main () {
    string[] inputs = { "8080", "" };
    foreach (string input in inputs) {
        try {
            print ("%d\n", parse_port (input));
        } catch (PortError.EMPTY error) {
            print ("empty: %s\n", error.message);
        } catch (PortError.OUT_OF_RANGE error) {
            print ("out of range: %s\n", error.message);
        }
    }
}
