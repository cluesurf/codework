String greeting = "Hello, \"world\"\n"

assert greeting.length() == 15
assert greeting.contains('"world"')
assert greeting.endsWith('\n')
print greeting
