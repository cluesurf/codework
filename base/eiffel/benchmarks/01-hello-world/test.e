note
	description: "Harness for Eiffel hello world."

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
			l_iterations, l_index, l_parsed: INTEGER
			l_arg, l_message: STRING
		do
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
				else
					l_index := l_index + 1
				end
			end

			create l_code
			l_message := ""
			from
				l_index := 1
			until
				l_index > l_iterations
			loop
				l_message := l_code.greet
				l_index := l_index + 1
			end
			io.put_string (l_message)
			io.put_new_line
		end

end
