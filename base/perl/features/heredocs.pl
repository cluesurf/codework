use v5.40;

my $sql = <<'SQL';
SELECT id
FROM users
SQL

my @lines = split /\n/, $sql;
say join(" | ", @lines);
say index($sql, "SQL") >= 0 ? "true" : "false";
