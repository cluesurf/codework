--!strict
--!native
-- Run with Luau's native codegen JIT backend: luau --codegen just-in-time-compilation.luau
@native
local function sumStep(limit: number): number
  local total = 0
  for value = 1, limit do
    total += value
  end
  return total
end

local startedAt = os.clock()
local total = sumStep(100_000)
local elapsed = os.clock() - startedAt

assert(total == 5_000_050_000)
print(total, string.format("%.6fs", elapsed))
