import std.stdio : writeln;
import std.traits : FieldNameTuple;

struct User {
    int id;
    string name;
}

string[] fieldNames(T)() {
    return [FieldNameTuple!T];
}

enum string[] userFields = fieldNames!User();
static assert(userFields == ["id", "name"]);

void main() {
    writeln(userFields, " ", userFields.length);
}
