moonscript = require "moonscript.base"
source = 'greet = (name) -> "Hello, #{name}!"\nreturn greet "Ada"'
lua_code = assert moonscript.to_lua source
fn = assert (load or loadstring) lua_code
print fn!
