string build_query() {
  string sql = @SQL
SELECT id
FROM users
SQL;
  return sql;
}
