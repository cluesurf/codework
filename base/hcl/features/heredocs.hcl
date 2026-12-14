locals {
  sql = <<SQL
SELECT id
FROM users
SQL
}

output "query" {
  value = local.sql
}
