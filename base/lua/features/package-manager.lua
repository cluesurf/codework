-- LuaRocks manifest (hello-demo-0.1.0-1.rockspec):
-- package = "hello-demo"
-- version = "0.1.0-1"
-- source = { url = "git+https://example.com/hello-demo.git" }
-- build = {
--   type = "builtin",
--   modules = { ["hello_demo"] = "src/hello_demo.lua" },
-- }
-- Build and install: luarocks make hello-demo-0.1.0-1.rockspec

local module = {}

function module.run()
  return "hello-demo"
end

print(module.run())
