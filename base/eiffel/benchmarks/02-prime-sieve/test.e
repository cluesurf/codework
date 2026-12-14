note
	description: "Harness for Eiffel prime sieve."

class
	TEST

inherit
	ARGUMENTS_32

create
	make

feature -- Initialization

	make
		local
			l_code: CODE
			l_limit, l_iterations, l_index, l_parsed: INTEGER
			l_saw_limit: BOOLEAN
			l_arg: STRING
			l_res: TUPLE [prime_count: INTEGER_64; last_prime: INTEGER_64; prime_sum: INTEGER_64]
		do
			l_limit := 1000000
			l_iterations := 1
			from
				l_index := 1
			until
				l_index > argument_count
			loop
				l_arg := argument (l_index).to_string_8
				if l_arg.same_string ("--iterations") and then l_index < argument_count then
					l_arg := argument (l_index + 1).to_string_8
					if l_arg.is_integer then
						l_parsed := l_arg.to_integer
						if l_parsed > 0 then
							l_iterations := l_parsed
						end
					end
					l_index := l_index + 2
				elseif not l_saw_limit and then l_arg.is_integer then
					l_limit := l_arg.to_integer
					l_saw_limit := True
					l_index := l_index + 1
				else
					l_index := l_index + 1
				end
			end

			create l_code
			l_res := [{INTEGER_64} 0, {INTEGER_64} 0, {INTEGER_64} 0]
			from
				l_index := 1
			until
				l_index > l_iterations
			loop
				l_res := l_code.sieve_primes (l_limit)
				l_index := l_index + 1
			end
			io.put_string (l_res.prime_count.out + " " + l_res.last_prime.out + " " + l_res.prime_sum.out)
			io.put_new_line
		end

end
