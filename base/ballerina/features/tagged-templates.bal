import ballerina/io;

function escapeHtml(object:RawTemplate template) returns string {
    string[] parts = template.strings;
    (any|error)[] values = template.insertions;
    string result = parts[0];
    foreach int i in 0 ..< values.length() {
        string safe = re `<`.replaceAll(values[i].toString(), "&lt;");
        safe = re `>`.replaceAll(safe, "&gt;");
        result += safe + parts[i + 1];
    }
    return result;
}

public function main() {
    string payload = "<script>";
    io:println(escapeHtml(`<p>${payload}</p>`));
}
