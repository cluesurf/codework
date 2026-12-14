local dir = (arg[0] or ""):match("^(.*[/\\])") or ""
local code = dofile(dir .. "code.lua")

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

local entries, total, unique = code.count_words(raw)

local out = {}
local limit = math.min(top_n, #entries)
for i = 1, limit do
  out[i] = entries[i][1] .. " " .. tostring(entries[i][2])
end
out[#out + 1] = string.format("total %d unique %d", total, unique)

io.stdout:write(table.concat(out, "\n") .. "\n")
