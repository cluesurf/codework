import std.array : join;
import std.stdio : writeln;

struct csv {
    static string format(const(string)[] fields) {
        return fields.join(",");
    }
}

struct tsv {
    static string format(const(string)[] fields) {
        return fields.join("\t");
    }
}

void main() {
    writeln(csv.format(["a", "b"]));
    writeln(tsv.format(["a", "b"]));
}
