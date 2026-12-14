// dub.sdl:
// name "app"
// dependency "helper-lib" version="~>1.0"
//
// dub.selections.json pins exact resolved dependency versions:
// { "fileVersion": 1, "versions": { "helper-lib": "1.2.3" } }
//
// Rebuild offline against locked selections: dub build --skip-registry=all
import std.stdio : writeln;

void main() {
    writeln("reproducible build via dub.selections.json");
}
