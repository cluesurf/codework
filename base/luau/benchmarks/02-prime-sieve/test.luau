--!strict
local Code = require("./code")
local limit = tonumber((...)) or 1000000
local count, lastPrime, total = Code.sievePrimes(limit)
print(string.format("%d %d %.0f", count, lastPrime, total))
