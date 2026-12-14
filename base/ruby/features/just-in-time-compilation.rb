# Run with Ruby's built-in YJIT compiler: ruby --yjit just-in-time-compilation.rb
def sum_step(limit)
  total = 0
  current = 1
  while current <= limit
    total += current
    current += 1
  end
  total
end

result = 0
30.times { result = sum_step(100_000) }

yjit_enabled = !!(defined?(RubyVM::YJIT) && RubyVM::YJIT.enabled?)
puts result
puts "yjit=#{yjit_enabled}"
