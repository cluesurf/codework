local greeting = "Hello, \"world\"\n"

assert(#greeting == 15)
assert(greeting:sub(-1) == "\n")

io.write(greeting)
print(#greeting)
