if ARGV.length < 1
  warn 'Usage: main.rb <input_file> [top_n]'
  exit 1
end

file_path = ARGV[0]
top_n = ARGV[1] ? [0, ARGV[1].to_i].max : 10

raw = File.binread(file_path)
counts = Hash.new(0)
total = 0

raw.downcase.scan(/[a-z]+/) do |word|
  counts[word] += 1
  total += 1
end

entries = counts.sort_by { |word, count| [-count, word] }
lines = entries.first(top_n).map { |word, count| "#{word} #{count}" }
lines << "total #{total} unique #{counts.size}"
$stdout.write("#{lines.join("\n")}\n")
