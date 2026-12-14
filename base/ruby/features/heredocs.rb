sql = <<SQL
SELECT id
FROM users
SQL

p sql.lines.map(&:chomp)
puts sql.include?("SQL")
