-- Host C embedding via the compact Lua C API (<lua.h>, <lauxlib.h>):
-- lua_State *L = luaL_newstate();
-- luaL_dostring(L, "return 6 * 7");
-- lua_Integer result = lua_tointeger(L, -1); /* 42 */
-- lua_close(L);

local function host_run_script(source)
  local chunk, compile_error = load(source, "embedded", "t", {})
  assert(chunk, compile_error)
  return chunk()
end

print(host_run_script("return 6 * 7"))
