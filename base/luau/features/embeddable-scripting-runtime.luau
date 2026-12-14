--!strict
-- Host C/C++ embedding via Luau's compact C API (<lua.h>, <luacode.h>):
-- lua_State* L = luaL_newstate();
-- char* bytecode = luau_compile("return 6 * 7", 12, nullptr, &bytecodeSize);
-- luau_load(L, "embedded", bytecode, bytecodeSize, 0);
-- lua_pcall(L, 0, 1, 0);
-- double result = lua_tonumber(L, -1); -- 42
-- lua_close(L);

local function hostRunScript(source: string): number
  local chunk, compileError = loadstring(source, "embedded")
  assert(chunk, compileError)
  return (chunk :: () -> number)()
end

local value = hostRunScript("return 6 * 7")
assert(value == 42)
print(value)
