import std.stdio : writeln;

string joinTwo(
    string first,
    string second,
) {
    return first ~ "-" ~ second;
}

void main() {
    string[] colors = [
        "red",
        "green",
        "blue",
    ];
    writeln(colors.length, " ", joinTwo("red", "blue",));
}
