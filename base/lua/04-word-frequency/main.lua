local file_path = arg[1]
if not file_path then
  io.stderr:write("Usage: main.lua <input_file> [top_n]\n")
  os.exit(1)
end

local top_n = tonumber(arg[2]) or 10
if top_n < 0 then top_n = 0 end

local handle, err = io.open(file_path, "rb")
if not handle then
  io.stderr:write("Failed to open file: " .. tostring(err) .. "\n")
  os.exit(1)
end
local raw = handle:read("*a")
handle:close()

local counts = {}
local total = 0
local unique = 0

for word in raw:gmatch("[A-Za-z]+") do
  local lw = word:lower()
  local c = counts[lw]
  if c then
    counts[lw] = c + 1
  else
    counts[lw] = 1
    unique = unique + 1
  end
  total = total + 1
end

local entries = {}
local idx = 0
for word, count in pairs(counts) do
  idx = idx + 1
  entries[idx] = { word, count }
end

table.sort(entries, function(a, b)
  if a[2] ~= b[2] then
    return a[2] > b[2]
  end
  return a[1] < b[1]
end)

local out = {}
local limit = math.min(top_n, #entries)
for i = 1, limit do
  out[i] = entries[i][1] .. " " .. tostring(entries[i][2])
end
out[#out + 1] = string.format("total %d unique %d", total, unique)

io.stdout:write(table.concat(out, "\n") .. "\n")
