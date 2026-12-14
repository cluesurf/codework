-- Run under LuaJIT's tracing JIT: luajit sum_step.lua
local function sum_step(limit)
  local total = 0
  for value = 1, limit do
    total = total + value
  end
  return total
end

local function jit_tier_report()
  if type(jit) == "table" and jit.status() then
    return "native trace jit active (" .. jit.version .. ")"
  end
  return "interpreter (run with luajit for native trace compilation)"
end

local result = sum_step(100000)
print(result)
print(jit_tier_report())
