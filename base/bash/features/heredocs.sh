#!/usr/bin/env bash

read -r -d '' sql <<'SQL' || true
SELECT id
FROM users
SQL

printf '%s\n' "$sql"
