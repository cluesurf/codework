note
	description: "Harness for Eiffel matrix multiplication."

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
			l_path, l_content, l_arg: STRING
			l_iterations, l_index, l_parsed: INTEGER
			l_data: TUPLE [size: INTEGER; left_mat: SPECIAL [REAL_64]; right_mat: SPECIAL [REAL_64]]
			l_lines: ARRAYED_LIST [STRING]
		do
			l_path := ""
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
				elseif l_path.is_empty then
					l_path := l_arg
					l_index := l_index + 1
				else
					l_index := l_index + 1
				end
			end

			create l_file.make_open_read (l_path)
			l_file.read_stream (l_file.count)
			l_content := l_file.last_string.twin
			l_file.close

			create l_code
			l_data := l_code.parse_matrices (l_content)
			create l_lines.make (0)
			from
				l_index := 1
			until
				l_index > l_iterations
			loop
				l_lines := l_code.multiply_matrices (l_data.size, l_data.left_mat, l_data.right_mat)
				l_index := l_index + 1
			end
			across l_lines as ic loop
				io.put_string (ic.item)
				io.put_new_line
			end
		end

end
