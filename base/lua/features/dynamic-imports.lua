package.preload["formatters.json"] = function()
  return {
    render = function(value)
      return tostring(value)
    end,
  }
end

package.preload["formatters.yaml"] = function()
  return {
    render = function(value)
      return tostring(value) .. "\n"
    end,
  }
end

local function format_value(kind, value)
  local formatter = require("formatters." .. kind)
  return formatter.render(value)
end

print(format_value("json", 7))
io.write(format_value("yaml", 7))
