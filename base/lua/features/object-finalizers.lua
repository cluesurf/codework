local cleanup_log = {}

local function make_resource_handle(name)
  return setmetatable({ name = name }, {
    __gc = function()
      cleanup_log[#cleanup_log + 1] = "released"
    end,
  })
end

local handle = make_resource_handle("socket")
handle = nil
collectgarbage("collect")

print(table.concat(cleanup_log, ", "))
