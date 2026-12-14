local ffi = require("ffi")

local input_path = arg[1]
local output_path = arg[2]
local out_w = tonumber(arg[3])
local out_h = tonumber(arg[4])

if not input_path or not output_path or not out_w or not out_h then
  io.stderr:write("Usage: main.lua <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n")
  os.exit(1)
end

local function clamp_int(v, lo, hi)
  if v < lo then return lo end
  if v > hi then return hi end
  return v
end

local handle, err = io.open(input_path, "rb")
if not handle then
  io.stderr:write("Failed to open input: " .. tostring(err) .. "\n")
  os.exit(1)
end
local raw = handle:read("*a")
handle:close()

local raw_len = #raw
local raw_ptr = ffi.cast("const uint8_t*", raw)

local i = 0
local tokens = {}
while #tokens < 4 and i < raw_len do
  while i < raw_len and (raw_ptr[i] == 32 or raw_ptr[i] == 9 or raw_ptr[i] == 10 or raw_ptr[i] == 13) do
    i = i + 1
  end
  if i < raw_len and raw_ptr[i] == 35 then
    while i < raw_len and raw_ptr[i] ~= 10 do
      i = i + 1
    end
  else
    local start = i
    while i < raw_len and raw_ptr[i] ~= 32 and raw_ptr[i] ~= 9 and raw_ptr[i] ~= 10 and raw_ptr[i] ~= 13 and raw_ptr[i] ~= 35 do
      i = i + 1
    end
    if i > start then
      tokens[#tokens + 1] = raw:sub(start + 1, i)
    end
  end
end

if #tokens < 4 or tokens[1] ~= "P6" or tonumber(tokens[4]) ~= 255 then
  io.stderr:write("Expected binary P6 PPM with maxval 255\n")
  os.exit(1)
end

local in_w = tonumber(tokens[2])
local in_h = tonumber(tokens[3])
local offset = i + 1
local in_pixels = in_w * in_h

local gray = ffi.new("double[?]", in_pixels)
local p = offset
for idx = 0, in_pixels - 1 do
  gray[idx] = 0.299 * raw_ptr[p] + 0.587 * raw_ptr[p + 1] + 0.114 * raw_ptr[p + 2]
  p = p + 3
end

local out_pixels = out_w * out_h
local resized = ffi.new("double[?]", out_pixels)

local x0s = ffi.new("int[?]", out_w)
local x1s = ffi.new("int[?]", out_w)
local fxs = ffi.new("double[?]", out_w)
local om_fxs = ffi.new("double[?]", out_w)

for dx = 0, out_w - 1 do
  local sx = out_w > 1 and ((dx * (in_w - 1)) / (out_w - 1)) or 0.0
  local x0 = math.floor(sx)
  local x1 = x0 + 1 < in_w and (x0 + 1) or (in_w - 1)
  local fx = sx - x0
  x0s[dx] = x0
  x1s[dx] = x1
  fxs[dx] = fx
  om_fxs[dx] = 1.0 - fx
end

for dy = 0, out_h - 1 do
  local sy = out_h > 1 and ((dy * (in_h - 1)) / (out_h - 1)) or 0.0
  local y0 = math.floor(sy)
  local y1 = y0 + 1 < in_h and (y0 + 1) or (in_h - 1)
  local fy = sy - y0
  local om_fy = 1.0 - fy
  local row0 = y0 * in_w
  local row1 = y1 * in_w
  local dst_row = dy * out_w
  for dx = 0, out_w - 1 do
    local x0 = x0s[dx]
    local x1 = x1s[dx]
    local fx = fxs[dx]
    local om_fx = om_fxs[dx]
    resized[dst_row + dx] =
      om_fx * om_fy * gray[row0 + x0] +
      fx * om_fy * gray[row0 + x1] +
      om_fx * fy * gray[row1 + x0] +
      fx * fy * gray[row1 + x1]
  end
end

local xm2 = ffi.new("int[?]", out_w)
local xm1 = ffi.new("int[?]", out_w)
local xp1 = ffi.new("int[?]", out_w)
local xp2 = ffi.new("int[?]", out_w)
for x = 0, out_w - 1 do
  xm2[x] = clamp_int(x - 2, 0, out_w - 1)
  xm1[x] = clamp_int(x - 1, 0, out_w - 1)
  xp1[x] = clamp_int(x + 1, 0, out_w - 1)
  xp2[x] = clamp_int(x + 2, 0, out_w - 1)
end

local horiz = ffi.new("double[?]", out_pixels)
for y = 0, out_h - 1 do
  local row = y * out_w
  for x = 0, out_w - 1 do
    horiz[row + x] =
      resized[row + xm2[x]] +
      4.0 * resized[row + xm1[x]] +
      6.0 * resized[row + x] +
      4.0 * resized[row + xp1[x]] +
      resized[row + xp2[x]]
  end
end

local blurred = ffi.new("double[?]", out_pixels)
local inv_256 = 1.0 / 256.0
for y = 0, out_h - 1 do
  local ym2 = clamp_int(y - 2, 0, out_h - 1) * out_w
  local ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
  local y0 = y * out_w
  local yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
  local yp2 = clamp_int(y + 2, 0, out_h - 1) * out_w
  for x = 0, out_w - 1 do
    blurred[y0 + x] = (
      horiz[ym2 + x] +
      4.0 * horiz[ym1 + x] +
      6.0 * horiz[y0 + x] +
      4.0 * horiz[yp1 + x] +
      horiz[yp2 + x]
    ) * inv_256
  end
end

local edges = ffi.new("double[?]", out_pixels)
local min_val = math.huge
local max_val = -math.huge
for y = 0, out_h - 1 do
  local ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
  local y0 = y * out_w
  local yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
  for x = 0, out_w - 1 do
    local l = xm1[x]
    local r = xp1[x]
    local tl = blurred[ym1 + l]
    local tc = blurred[ym1 + x]
    local tr = blurred[ym1 + r]
    local ml = blurred[y0 + l]
    local mr = blurred[y0 + r]
    local bl = blurred[yp1 + l]
    local bc = blurred[yp1 + x]
    local br = blurred[yp1 + r]
    local gx = -tl + tr - 2.0 * ml + 2.0 * mr - bl + br
    local gy = -tl - 2.0 * tc - tr + bl + 2.0 * bc + br
    local mag = math.sqrt(gx * gx + gy * gy)
    edges[y0 + x] = mag
    if mag < min_val then min_val = mag end
    if mag > max_val then max_val = mag end
  end
end

local pixels = ffi.new("uint8_t[?]", out_pixels)
local span = max_val - min_val
local min_byte = 255
local max_byte = 0
local total = 0

if span < 1e-12 then
  min_byte = 0
  max_byte = 0
else
  local scale = 255.0 / span
  for idx = 0, out_pixels - 1 do
    local val = math.floor((edges[idx] - min_val) * scale + 0.5)
    if val < 0 then val = 0 elseif val > 255 then val = 255 end
    pixels[idx] = val
    if val < min_byte then min_byte = val end
    if val > max_byte then max_byte = val end
    total = total + val
  end
end

local out_handle, out_err = io.open(output_path, "wb")
if not out_handle then
  io.stderr:write("Failed to open output: " .. tostring(out_err) .. "\n")
  os.exit(1)
end
out_handle:write(string.format("P5\n%d %d\n255\n", out_w, out_h))
out_handle:write(ffi.string(pixels, out_pixels))
out_handle:close()

local mean = total / out_pixels
print(string.format("dimensions %dx%d min %d max %d mean %.4f sum %d", out_w, out_h, min_byte, max_byte, mean, total))
