sql=$(cat <<'SQL'
SELECT id
FROM users
SQL
)

print -r -- "$sql"
