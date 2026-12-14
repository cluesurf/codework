--!strict
-- Compile to portable Luau register bytecode: luau-compile --binary hello.luau
-- Execute on the managed Luau bytecode VM:    luau hello.luau
local function hello(): string
  return "Hello, Ada!"
end

print(hello())
