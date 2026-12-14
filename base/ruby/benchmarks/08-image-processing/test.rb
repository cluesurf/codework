require_relative 'code'

if ARGV.length < 4
  warn 'Usage: test.rb <input_ppm> <output_pgm> <out_width> <out_height> [workers]'
  exit 1
end

input_path = ARGV[0]
output_path = ARGV[1]
out_w = ARGV[2].to_i
out_h = ARGV[3].to_i

raw = File.binread(input_path)
pixels, min_byte, max_byte, mean, total = process_image(raw, out_w, out_h)

header = "P5\n#{out_w} #{out_h}\n255\n".b
File.binwrite(output_path, header + pixels.pack('C*'))

puts format('dimensions %dx%d min %d max %d mean %.4f sum %d', out_w, out_h, min_byte, max_byte, mean, total)
