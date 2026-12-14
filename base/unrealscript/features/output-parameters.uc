class PortParser extends Object;

function bool TryParsePort(string Text, out int Port) {
    if (Text != "" && string(int(Text)) == Text) {
        Port = int(Text);
        return true;
    }
    Port = 0;
    return false;
}

function Run() {
    local int Port;
    local bool ValidOk, InvalidOk;
    ValidOk = TryParsePort("8080", Port);
    InvalidOk = TryParsePort("abc", Port);
}
