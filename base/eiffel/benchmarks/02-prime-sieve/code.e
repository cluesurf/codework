note
	description: "Sieve of Eratosthenes in Eiffel."

class
	CODE

feature -- Computation

	sieve_primes (a_limit: INTEGER): TUPLE [prime_count: INTEGER_64; last_prime: INTEGER_64; prime_sum: INTEGER_64]
			-- Compute prime count, largest prime, and sum up to `a_limit`.
		require
			non_negative_limit: a_limit >= 0
		local
			l_is_prime: SPECIAL [NATURAL_8]
			l_p, l_m, l_limit64: INTEGER_64
			l_n: INTEGER
			l_count, l_last, l_sum: INTEGER_64
		do
			if a_limit < 2 then
				Result := [{INTEGER_64} 0, {INTEGER_64} 0, {INTEGER_64} 0]
			else
				create l_is_prime.make_filled (1, a_limit + 1)
				l_is_prime.put (0, 0)
				l_is_prime.put (0, 1)

				l_limit64 := a_limit.to_integer_64
				from
					l_p := 2
				until
					l_p * l_p > l_limit64
				loop
					if l_is_prime.item (l_p.to_integer_32) /= 0 then
						from
							l_m := l_p * l_p
						until
							l_m > l_limit64
						loop
							l_is_prime.put (0, l_m.to_integer_32)
							l_m := l_m + l_p
						end
					end
					l_p := l_p + 1
				end

				from
					l_n := 2
				until
					l_n > a_limit
				loop
					if l_is_prime.item (l_n) /= 0 then
						l_count := l_count + 1
						l_last := l_n.to_integer_64
						l_sum := l_sum + l_last
					end
					l_n := l_n + 1
				end

				Result := [l_count, l_last, l_sum]
			end
		ensure
			non_negative_count: Result.prime_count >= 0
		end

end
