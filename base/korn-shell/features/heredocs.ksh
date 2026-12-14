#!/usr/bin/env ksh
sql=$(cat <<'SQL'
SELECT id
FROM users
SQL
)
print -r -- "$sql"
