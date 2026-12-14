note
	description: "Harness for Eiffel word frequency."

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
			l_file: RAW_FILE
			l_path, l_raw, l_arg: STRING
			l_top_n, l_iterations, l_index, l_pos, l_parsed: INTEGER
			l_lines: ARRAYED_LIST [STRING]
		do
			l_path := ""
			l_top_n := 10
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
					l_pos := l_pos + 1
					if l_pos = 1 then
						l_path := l_arg
					elseif l_pos = 2 and then l_arg.is_integer then
						l_top_n := l_arg.to_integer
					end
					l_index := l_index + 1
				end
			end

			create l_file.make_open_read (l_path)
			if l_file.count > 0 then
				l_file.read_stream (l_file.count)
				l_raw := l_file.last_string.twin
			else
				l_raw := ""
			end
			l_file.close

			create l_code
			create l_lines.make (0)
			from
				l_index := 1
			until
				l_index > l_iterations
			loop
				l_lines := l_code.count_words (l_raw, l_top_n)
				l_index := l_index + 1
			end
			across l_lines as ic loop
				io.put_string (ic.item)
				io.put_new_line
			end
		end

end
