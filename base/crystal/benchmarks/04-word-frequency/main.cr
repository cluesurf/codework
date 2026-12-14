if ARGV.size < 1
  STDERR.puts "Usage: main.cr <input_file> [top_n]"
  exit 1
end

file_path = ARGV[0]
top_n = ARGV.size >= 2 ? Math.max(0, ARGV[1].to_i) : 10

raw = File.open(file_path, "rb", &.getb_to_end)
counts = Hash(String, Int64).new(0_i64)
word = IO::Memory.new(64)
total = 0_i64

raw.each do |b|
  if b >= 97_u8 && b <= 122_u8
    word.write_byte(b)
  elsif b >= 65_u8 && b <= 90_u8
    word.write_byte(b + 32_u8)
  elsif word.size > 0
    counts[word.to_s] += 1_i64
    total += 1_i64
    word.clear
  end
end

if word.size > 0
  counts[word.to_s] += 1_i64
  total += 1_i64
end

entries = counts.to_a
entries.sort! do |a, b|
  cmp = b[1] <=> a[1]
  cmp != 0 ? cmp : a[0] <=> b[0]
end

output = String.build do |io|
  limit = Math.min(top_n, entries.size)
  limit.times do |i|
    entry = entries[i]
    io << entry[0] << ' ' << entry[1] << '\n'
  end
  io << "total " << total << " unique " << counts.size << '\n'
end

STDOUT.print(output)
