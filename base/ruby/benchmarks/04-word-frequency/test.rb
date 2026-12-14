require_relative 'code'

if ARGV.length < 1
  warn 'Usage: test.rb <input_file> [top_n]'
  exit 1
end

file_path = ARGV[0]
top_n = ARGV[1] ? [0, ARGV[1].to_i].max : 10

raw = File.binread(file_path)
top, total, unique = count_word_frequencies(raw, top_n)

lines = top.map { |word, count| "#{word} #{count}" }
lines << "total #{total} unique #{unique}"
$stdout.write("#{lines.join("\n")}\n")
