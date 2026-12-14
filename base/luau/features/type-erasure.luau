--!strict
local BoxMetatable = {}

type Box<T> = typeof(setmetatable({} :: { value: T }, BoxMetatable))

local function makeBox<T>(value: T): Box<T>
  return setmetatable({ value = value }, BoxMetatable)
end

local function sameRuntimeBox(): boolean
  local numberBox: Box<number> = makeBox(1)
  local stringBox: Box<string> = makeBox("a")
  return getmetatable(numberBox) == getmetatable(stringBox)
    and typeof(numberBox) == typeof(stringBox)
end

assert(sameRuntimeBox() == true)
print(sameRuntimeBox())
