local dir = (arg[0] or ""):match("^(.*[/\\])") or ""
local code = dofile(dir .. "code.lua")

local limit = tonumber(arg[1]) or 1000000
local count, last_prime, total = code.sieve(limit)
print(string.format("%d %d %.0f", count, last_prime, total))
