#!/bin/sh

sql=$(cat <<'SQL'
SELECT id
FROM users
SQL
)

printf '%s\n' "$sql"
