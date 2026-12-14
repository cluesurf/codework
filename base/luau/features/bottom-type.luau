--!strict
local function fail(message: string): never
  error(message)
end

local function requirePositive(n: number): number
  if n > 0 then
    return n
  else
    return fail(`Expected positive number, got {n}`)
  end
end

assert(requirePositive(8) == 8)
print(requirePositive(8))
