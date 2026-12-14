// Triple-quoted uninterpreted strings preserve backslashes verbatim.
const rawPath = """C:\users\ada\notes.txt""";
const escapedPath = "C:\\users\\ada\\notes.txt";

assert(rawPath == escapedPath);
writeln(rawPath);
