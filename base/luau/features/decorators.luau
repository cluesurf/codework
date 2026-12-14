--!strict
-- Luau supports built-in function attributes (`@native`, `@checked`) directly on
-- declarations and uses higher-order wrappers for runtime call decoration.
local history: { number } = {}

local function traceCalls(target: (number) -> number): (number) -> number
  return function(input: number): number
    table.insert(history, input)
    return target(input)
  end
end

@native
local function tripleBase(x: number): number
  return x * 3
end

local triple = traceCalls(tripleBase)
local first = triple(4)
local second = triple(7)

assert(first == 12 and second == 21)
assert(#history == 2 and history[1] == 4 and history[2] == 7)
print(first, second, history[1], history[2])
