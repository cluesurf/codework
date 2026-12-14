--!strict
-- Tail-position accumulator recursion syntax inherited from Lua.
-- Note: Luau preserves call frames for stack traces (up to LUAI_MAXCALLS = 20000),
-- so large depths like 100000 use an iterative loop in production code.
local function sumTo(n: number, accumulator: number): number
  if n <= 0 then
    return accumulator
  end
  return sumTo(n - 1, accumulator + n)
end

print(sumTo(1000, 0))
