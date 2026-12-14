;; Host C embedding via the Lua C API (<lua.h>, <lauxlib.h>) with fennel.lua:
;;   lua_State *L = luaL_newstate();
;;   luaL_openlibs(L);
;;   luaL_dostring(L, "local f = require('fennel'); return f.eval('(* 6 7)')");
;;   lua_Integer result = lua_tointeger(L, -1); /* 42 */
;;   lua_close(L);

(fn host-run-script [source]
  (local (chunk compile-error) (load source "embedded" "t" {}))
  (assert chunk compile-error)
  (chunk))

(print (host-run-script "return 6 * 7"))
