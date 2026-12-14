// Host C API embeds Squirrel via sq_open, sq_compilebuffer, sq_call, sq_getinteger, sq_close.
local sandbox = {};
local chunk = compilestring("return 6 * 7").bindenv(sandbox);
local result = chunk();
print(result + "\n");
