my Str $sql = q:to/SQL/;
SELECT id
FROM users
SQL

say $sql.lines.Array.raku;
say $sql.contains('SQL');
