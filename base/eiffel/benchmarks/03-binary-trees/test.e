note
	description: "Harness for Eiffel binary trees."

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
			l_max_depth, l_iterations, l_index, l_parsed: INTEGER
			l_saw_depth: BOOLEAN
			l_arg: STRING
			l_lines: ARRAYED_LIST [STRING]
		do
			l_max_depth := 14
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
				elseif not l_saw_depth and then l_arg.is_integer then
					l_max_depth := l_arg.to_integer
					l_saw_depth := True
					l_index := l_index + 1
				else
					l_index := l_index + 1
				end
			end

			create l_code
			create l_lines.make (0)
			from
				l_index := 1
			until
				l_index > l_iterations
			loop
				l_lines := l_code.run_binary_trees (l_max_depth)
				l_index := l_index + 1
			end
			across l_lines as ic loop
				io.put_string (ic.item)
				io.put_new_line
			end
		end

end
