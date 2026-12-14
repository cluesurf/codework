-- Under LuaJIT (or cffi-lua), declare libc symbols directly with ffi.cdef
local ok, ffi = pcall(require, "ffi")
if ok then
  ffi.cdef[[
    int abs(int value);
  ]]
  print(ffi.C.abs(-42))
  print(ffi.C.abs(17))
else
  -- Standard PUC-Rio Lua exposes C symbols via lua_register or package.loadlib
  local c_abs = math.abs
  print(c_abs(-42))
  print(c_abs(17))
end
