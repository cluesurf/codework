$sql = @(SQL)
  SELECT id
  FROM users
  | SQL

notice($sql)
