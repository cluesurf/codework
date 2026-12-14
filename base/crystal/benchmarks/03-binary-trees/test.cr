require "./code"

requested = ARGV.size >= 1 ? ARGV[0].to_i : 14
run_binary_trees(requested).each do |line|
  puts line
end
