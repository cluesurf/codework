locals {
  sql = <<SQL
SELECT id
FROM users
SQL
}

output "sql" {
  value = local.sql
}
