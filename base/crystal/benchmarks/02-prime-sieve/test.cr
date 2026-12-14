require "./code"

limit = ARGV.size >= 1 ? ARGV[0].to_i64 : 1_000_000_i64
count, last_prime, total = sieve_primes(limit)
puts "#{count} #{last_prime} #{total}"
