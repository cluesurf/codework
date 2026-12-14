sql = <<-SQL
  SELECT id
  FROM users
  SQL

puts sql.lines.inspect
puts sql.includes?("SQL")
