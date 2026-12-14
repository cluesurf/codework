require "./code"

if ARGV.size < 1
  STDERR.puts "Usage: test.cr <input_file> [top_n]"
  exit 1
end

file_path = ARGV[0]
top_n = ARGV.size >= 2 ? Math.max(0, ARGV[1].to_i) : 10

raw = File.open(file_path, "rb", &.getb_to_end)
top_entries, total, unique = count_word_frequencies(raw, top_n)

output = String.build do |io|
  top_entries.each do |entry|
    io << entry[0] << ' ' << entry[1] << '\n'
  end
  io << "total " << total << " unique " << unique << '\n'
end

STDOUT.print(output)
