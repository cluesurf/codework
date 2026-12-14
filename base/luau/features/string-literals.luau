--!strict
local greeting = "Hello, \"world\"\n"

assert(#greeting == 15)
assert(string.byte(greeting, #greeting) == 10)
print(greeting)
print(#greeting)
