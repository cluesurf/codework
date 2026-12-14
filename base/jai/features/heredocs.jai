#import "Basic";
#import "String";

sql :: #string SQL
SELECT id
FROM users
SQL

main :: () {
    trimmed := trim_right(sql, "\n");
    lines := split(trimmed, "\n");
    has_marker := contains(sql, "SQL");
    print("lines=% contains_marker=%\n", lines, has_marker);
}
