local ffi = require("ffi")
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
local raw = handle:read("*a")
handle:close()

local iter = raw:gmatch("%S+")
local n = tonumber(iter())
local count = n * n

local a = ffi.new("double[?]", count)
local b = ffi.new("double[?]", count)

for i = 0, count - 1 do
  a[i] = tonumber(iter())
end
for i = 0, count - 1 do
  b[i] = tonumber(iter())
end

local summary = code.multiply_matrices(n, a, b)

print(string.format("size %d", summary.size))
print(string.format("trace %.6f", summary.trace))
print(string.format("sum %.6f", summary.sum))
print(string.format("corners %.6f %.6f %.6f", summary.c00, summary.cmid, summary.clast))
