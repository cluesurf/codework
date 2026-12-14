-- MoonScript runs inside the embeddable Lua VM (host C uses luaL_newstate + lua_pcall)
moonscript = require "moonscript.base"
chunk = assert moonscript.loadstring "return 6 * 7"
result = chunk!
print result
