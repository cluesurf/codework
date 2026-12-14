local dir = (arg[0] or ""):match("^(.*[/\\])") or ""
local code = dofile(dir .. "code.lua")

local file_path = arg[1]
if not file_path then
  io.stderr:write("Usage: main.lua <input_file>\n")
  os.exit(1)
end

local handle, err = io.open(file_path, "r")
if not handle then
  io.stderr:write("Failed to open file: " .. tostring(err) .. "\n")
  os.exit(1)
end

local output = {}
for raw in handle:lines() do
  local line = raw:match("^%s*(.-)%s*$")
  if #line > 0 and line:sub(1, 1) ~= "#" then
    local ok, res = code.evaluate_line(line)
    if ok then
      local normalized = math.abs(res) < 1e-12 and 0.0 or res
      output[#output + 1] = string.format("ok %.6f", normalized)
    else
      output[#output + 1] = "error " .. res
    end
  end
end
handle:close()

if #output > 0 then
  io.stdout:write(table.concat(output, "\n") .. "\n")
end
