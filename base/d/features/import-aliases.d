// json_parser.d and toml_parser.d each export `string parse(string input)`.
import json_parser : parseJson = parse;
import toml_parser : parseToml = parse;
import std.stdio : writeln;

void main() {
    writeln(parseJson("{}"));
    writeln(parseToml("a = 1"));
}
