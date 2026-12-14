local ffi = require("ffi")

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
local c = ffi.new("double[?]", count)

for i = 0, count - 1 do
  a[i] = tonumber(iter())
end
for i = 0, count - 1 do
  b[i] = tonumber(iter())
end

for i = 0, n - 1 do
  local i_row = i * n
  for k = 0, n - 1 do
    local aik = a[i_row + k]
    if aik ~= 0.0 then
      local k_row = k * n
      for j = 0, n - 1 do
        c[i_row + j] = c[i_row + j] + aik * b[k_row + j]
      end
    end
  end
end

local trace = 0.0
for i = 0, n - 1 do
  trace = trace + c[i * n + i]
end

local total = 0.0
for i = 0, count - 1 do
  total = total + c[i]
end

local mid = math.floor(n / 2)
local c00 = c[0]
local cmid = c[mid * n + mid]
local clast = c[count - 1]

print(string.format("size %d", n))
print(string.format("trace %.6f", trace))
print(string.format("sum %.6f", total))
print(string.format("corners %.6f %.6f %.6f", c00, cmid, clast))
