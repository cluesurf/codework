require_relative 'code'

limit = ARGV[0] ? ARGV[0].to_i : 1_000_000
count, last_prime, total = sieve_primes(limit)
puts "#{count} #{last_prime} #{total}"
