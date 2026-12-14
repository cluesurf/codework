import ballerina/io;

function csv(object:RawTemplate template) returns string {
    string[] parts = template.strings;
    (any|error)[] values = template.insertions;
    string output = parts[0];
    foreach int i in 0 ..< values.length() {
        string raw = values[i].toString();
        string cell = raw.includes(",") ? string `"${raw}"` : raw;
        output += cell + parts[i + 1];
    }
    return output;
}

public function main() {
    string city = "Portland, OR";
    int zip = 97201;
    io:println(csv(`${city},${zip}`));
    io:println(csv(`${"Bend"},${97701}`));
}
