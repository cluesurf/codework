local dir = (arg[0] or ""):match("^(.*[/\\])") or ""
local code = dofile(dir .. "code.lua")

local input_path = arg[1]
local output_path = arg[2]
local out_w = tonumber(arg[3])
local out_h = tonumber(arg[4])

if not input_path or not output_path or not out_w or not out_h then
  io.stderr:write("Usage: main.lua <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n")
  os.exit(1)
end

local handle, err = io.open(input_path, "rb")
if not handle then
  io.stderr:write("Failed to open input: " .. tostring(err) .. "\n")
  os.exit(1)
end
local raw = handle:read("*a")
handle:close()

local image, proc_err = code.process_image(raw, out_w, out_h)
if not image then
  io.stderr:write(tostring(proc_err) .. "\n")
  os.exit(1)
end

local out_handle, out_err = io.open(output_path, "wb")
if not out_handle then
  io.stderr:write("Failed to open output: " .. tostring(out_err) .. "\n")
  os.exit(1)
end
out_handle:write(string.format("P5\n%d %d\n255\n", image.width, image.height))
out_handle:write(image.pixels)
out_handle:close()

print(string.format("dimensions %dx%d min %d max %d mean %.4f sum %d", image.width, image.height, image.min_byte, image.max_byte, image.mean, image.sum))
