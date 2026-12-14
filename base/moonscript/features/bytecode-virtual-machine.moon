-- Compiles MoonScript to Lua and dumps portable Lua VM bytecode
moonscript = require "moonscript.base"
fn = assert moonscript.loadstring 'print "Hello, Ada!"'
bytecode = string.dump fn
loaded = assert (load or loadstring) bytecode
loaded!
