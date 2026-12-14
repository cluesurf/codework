import std.algorithm : canFind;
import std.stdio : writeln;
import std.string : splitLines;

enum string sql = q"SQL
SELECT id
FROM users
SQL";

void main() {
    writeln(splitLines(sql));
    writeln(sql.canFind("SQL"));
}
