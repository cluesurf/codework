sequence address = """Line 1
Line 2"""

printf(1, "HasNewline=%d\n", {find('\n', address) > 0})
puts(1, address & "\n")
