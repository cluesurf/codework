// Triple-quoted string literal preserving an embedded newline
let address = """Line 1
Line 2"""

assert address == "Line 1\nLine 2"
print(address)
