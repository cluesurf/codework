function formatRow(label, value,    row) {
  row = sprintf("%-6s=%.2f", label, value)
  return row
}

BEGIN {
  print formatRow("pi", 3.14159)
  print formatRow("e", 2.71828)
}
