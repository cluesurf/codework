require "./code"

if ARGV.size < 4
  STDERR.puts "Usage: test.cr <input_ppm> <output_pgm> <out_width> <out_height> [workers]"
  exit 1
end

input_path = ARGV[0]
output_path = ARGV[1]
out_w = ARGV[2].to_i
out_h = ARGV[3].to_i

raw = File.open(input_path, "rb", &.getb_to_end)
result = process_image(raw, out_w, out_h)

File.open(output_path, "wb") do |f|
  f.print(result.header)
  f.write(result.pixels)
end

puts sprintf(
  "dimensions %dx%d min %d max %d mean %.4f sum %d",
  result.width,
  result.height,
  result.min_byte,
  result.max_byte,
  result.mean,
  result.total
)
