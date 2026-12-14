import code;
import std.conv : to;
import std.stdio : writeln;

void main(string[] args) {
    int requested = 14;
    if (args.length > 1) {
        requested = to!int(args[1]);
    }

    foreach (line; runBinaryTrees(requested)) {
        writeln(line);
    }
}
