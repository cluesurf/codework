require_relative 'code'

requested = ARGV[0] ? ARGV[0].to_i : 14
puts run_binary_trees(requested).join("\n")
