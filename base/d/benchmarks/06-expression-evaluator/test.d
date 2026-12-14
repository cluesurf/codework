import code;
import core.stdc.stdlib : exit;
import std.file : readText;
import std.stdio : stderr, writeln;

void main(string[] args) {
    if (args.length < 2) {
        stderr.writeln("Usage: program <input_file>");
        exit(1);
    }

    string content = readText(args[1]);
    foreach (line; evaluateContent(content)) {
        writeln(line);
    }
}
