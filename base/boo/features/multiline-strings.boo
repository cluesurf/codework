address = """Line 1
Line 2"""

lines = address.Split(char('\n'))
print("lines=$(lines.Length)")  # lines=2
for line in lines:
    print(line)
