local port <const> = 8080
local next_port = port + 1

-- Reassigning a <const> local is rejected at compile time by Lua 5.4
local chunk, compile_error = load("local port <const> = 8080; port = 9090")
assert(chunk == nil)

print(next_port)
print(compile_error)
