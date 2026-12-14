require_relative 'code'

if ARGV.length < 1
  warn 'Usage: test.rb <input_file>'
  exit 1
end

raw_lines = File.read(ARGV[0], encoding: 'UTF-8').split(/\r?\n/)
output = []
raw_lines.each do |raw|
  line = raw.strip
  next if line.empty? || line.start_with?('#')

  output << evaluate_line(line)
end

$stdout.write(output.empty? ? '' : "#{output.join("\n")}\n")
