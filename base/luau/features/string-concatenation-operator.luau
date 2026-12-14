--!strict
local function concatParts(first: string, middle: string, last: string): string
  return first .. middle .. last
end

local first = "Ada"
local last = "Lovelace"
local fullName = first .. " " .. last

assert(fullName == "Ada Lovelace")
print(fullName)
print(concatParts("v", "", "2"))
