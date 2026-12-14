-- Interactive session: lua
-- > x = 21
-- > x * 2
-- 42
local function run_repl(inputs)
  local session = setmetatable({}, { __index = _G })
  local last_output
  for _, line in ipairs(inputs) do
    local chunk = load("return " .. line, "repl", "t", session)
      or assert(load(line, "repl", "t", session))
    last_output = chunk()
  end
  return last_output
end

print(run_repl({ "x = 21", "x * 2" }))
