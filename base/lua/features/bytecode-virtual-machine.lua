-- Compile to portable Lua VM bytecode: luac -o hello.luac hello.lua
-- Execute on the Lua bytecode VM:      lua hello.luac
local function hello()
  print("Hello, Ada!")
end

local bytecode = string.dump(hello)
local loaded = assert(load(bytecode, "hello.luac", "b"))
loaded()
