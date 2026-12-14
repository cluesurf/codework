--!strict
type Formatter = {
  render: (value: number) -> string,
}

-- Luau evaluates require() at runtime only inside the executed branch.
local function formatValue(kind: "json" | "yaml", value: number): string
  local formatter: Formatter
  if kind == "json" then
    formatter = require("./json") :: Formatter
  else
    formatter = require("./yaml") :: Formatter
  end
  return formatter.render(value)
end

return formatValue
