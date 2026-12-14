require "./code"

if ARGV.size < 1
  STDERR.puts "Usage: test.cr <input_file>"
  exit 1
end

lines = File.read_lines(ARGV[0])
output = evaluate_lines(lines)
STDOUT.print(output.empty? ? "" : "#{output.join("\n")}\n")
