import ballerina/io;

// Workaround: Ballerina omits user-defined type parameters <T>, so generic
// containers return anydata and callers narrow safely with dependently typed ensureType().
function firstOrDefault(anydata[] items, anydata fallback) returns anydata {
    return items.length() > 0 ? items[0] : fallback;
}

public function main() returns error? {
    int firstNumber = check firstOrDefault([10, 20], 0).ensureType();
    string firstText = check firstOrDefault([], "none").ensureType();
    io:println(firstNumber);
    io:println(firstText);
}
