--!strict
-- Returning `any` models a value crossing from an untyped or `--!nonstrict` module.
local function loadRaw(flag: boolean): any
  if flag then
    return 21
  end
  return "bad"
end

local function doubleCount(n: number): number
  if type(n) ~= "number" or n % 1 ~= 0 then
    error(`Contract error: expected integer, got {typeof(n)}`)
  end
  return n * 2
end

print(doubleCount(loadRaw(true)))
local ok, failure = pcall(doubleCount, loadRaw(false))
print(ok, failure)
