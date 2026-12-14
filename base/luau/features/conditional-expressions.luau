--!strict
local function classify(temperature: number): string
  local tier = if temperature >= 30 then "hot" elseif temperature >= 15 then "mild" else "cold"
  return tier
end

assert(classify(32) == "hot")
assert(classify(20) == "mild")
assert(classify(5) == "cold")
print(classify(32), classify(20), classify(5))
