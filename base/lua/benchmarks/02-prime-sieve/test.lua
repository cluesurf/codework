local dir = (arg[0] or ""):match("^(.*[/\\])") or ""
local code = dofile(dir .. "code.lua")

local limit = tonumber(arg[1]) or 1000000
local count, last_prime, total = code.sieve(limit)
local total_str = tostring(total):gsub("ULL$", "")
print(string.format("%d %d %s", count, last_prime, total_str))
