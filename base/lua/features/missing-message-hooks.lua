local DynamicProxy = {}

function DynamicProxy.new()
  return setmetatable({}, {
    __index = function(_, method_name)
      return function(_, ...)
        local parts = {}
        for index = 1, select("#", ...) do
          parts[index] = tostring(select(index, ...))
        end
        return "called:" .. method_name .. "(" .. table.concat(parts, ",") .. ")"
      end
    end,
  })
end

local proxy = DynamicProxy.new()
print(proxy:fetchUser(42))
print(proxy:ping())
