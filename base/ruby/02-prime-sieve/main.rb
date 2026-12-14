limit = ARGV[0] ? ARGV[0].to_i : 1_000_000

if limit < 2
  puts '0 0 0'
  exit 0
end

is_prime = Array.new(limit + 1, true)
is_prime[0] = false
is_prime[1] = false

root = Integer.sqrt(limit)
p = 2
while p <= root
  if is_prime[p]
    m = p * p
    while m <= limit
      is_prime[m] = false
      m += p
    end
  end
  p += 1
end

count = 0
last_prime = 0
total = 0
i = 2
while i <= limit
  if is_prime[i]
    count += 1
    last_prime = i
    total += i
  end
  i += 1
end

puts "#{count} #{last_prime} #{total}"
