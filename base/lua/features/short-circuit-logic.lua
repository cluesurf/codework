local probe_count = 0

local function safe_divides(divisor, dividend)
  return divisor ~= 0 and (dividend % divisor == 0)
end

local function probe_side_effect()
  probe_count = probe_count + 1
  return true
end

local divides_zero = safe_divides(0, 10)
local skipped = true or probe_side_effect()

print(divides_zero, skipped, probe_count)
