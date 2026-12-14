--!strict
type Container<T = string> = {
  value: T,
}

local function makeContainer<T>(value: T): Container<T>
  return { value = value }
end

local defaultBox: Container = makeContainer("ready")
local numberBox: Container<number> = makeContainer(42)

assert(defaultBox.value == "ready" and numberBox.value == 42)
print(defaultBox.value, numberBox.value)
