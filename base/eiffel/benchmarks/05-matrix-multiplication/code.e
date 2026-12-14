note
	description: "Dense IEEE-754 double i-k-j matrix multiplication in Eiffel."

class
	CODE

feature -- Formatting

	format_fixed_6 (a_value: REAL_64): STRING
			-- Format `a_value` to 6 decimal places, normalizing `-0.000000`.
		local
			l_clean, l_mag: REAL_64
			l_negative: BOOLEAN
			l_scaled, l_whole, l_frac: INTEGER_64
			l_frac_str: STRING
		do
			if a_value.abs < 1.0e-12 then
				l_clean := 0.0
			else
				l_clean := a_value
			end
			l_negative := l_clean < 0.0
			l_mag := l_clean.abs
			l_scaled := (l_mag * 1000000.0 + 0.5).floor_real_64.truncated_to_integer_64
			l_whole := l_scaled // 1000000
			l_frac := l_scaled \\ 1000000
			l_frac_str := l_frac.out
			from
			until
				l_frac_str.count >= 6
			loop
				l_frac_str.prepend_character ('0')
			end
			create Result.make (24)
			if l_negative and l_scaled > 0 then
				Result.append_character ('-')
			end
			Result.append (l_whole.out)
			Result.append_character ('.')
			Result.append (l_frac_str)
		end

feature -- Computation

	parse_matrices (a_content: STRING): TUPLE [size: INTEGER; left_mat: SPECIAL [REAL_64]; right_mat: SPECIAL [REAL_64]]
			-- Parse square matrix dimension N and dense row-major matrices A and B.
		local
			l_tokens: ARRAYED_LIST [STRING]
			l_len, l_i, l_start, l_size, l_total: INTEGER
			l_left, l_right: SPECIAL [REAL_64]
		do
			create l_tokens.make (1024)
			l_len := a_content.count
			from
				l_i := 1
			until
				l_i > l_len
			loop
				from
				until
					l_i > l_len or else not (a_content.item (l_i) = ' ' or a_content.item (l_i) = '%T' or a_content.item (l_i) = '%N' or a_content.item (l_i) = '%R')
				loop
					l_i := l_i + 1
				end
				if l_i <= l_len then
					l_start := l_i
					from
					until
						l_i > l_len or else (a_content.item (l_i) = ' ' or a_content.item (l_i) = '%T' or a_content.item (l_i) = '%N' or a_content.item (l_i) = '%R')
					loop
						l_i := l_i + 1
					end
					l_tokens.extend (a_content.substring (l_start, l_i - 1))
				end
			end

			l_size := l_tokens.i_th (1).to_integer
			l_total := l_size * l_size
			create l_left.make_filled (0.0, l_total)
			create l_right.make_filled (0.0, l_total)
			from
				l_i := 0
			until
				l_i >= l_total
			loop
				l_left.put (l_tokens.i_th (2 + l_i).to_double, l_i)
				l_right.put (l_tokens.i_th (2 + l_total + l_i).to_double, l_i)
				l_i := l_i + 1
			end
			Result := [l_size, l_left, l_right]
		end

	multiply_matrices (a_size: INTEGER; a_left, a_right: SPECIAL [REAL_64]): ARRAYED_LIST [STRING]
			-- Compute dense row-major i-k-j matrix product and summary lines.
		require
			positive_size: a_size >= 1
		local
			l_total, l_row, l_pivot, l_col, l_row_off, l_piv_off, l_i, l_mid: INTEGER
			l_product: SPECIAL [REAL_64]
			l_factor, l_trace, l_sum: REAL_64
		do
			l_total := a_size * a_size
			create l_product.make_filled (0.0, l_total)

			from
				l_row := 0
			until
				l_row >= a_size
			loop
				l_row_off := l_row * a_size
				from
					l_pivot := 0
				until
					l_pivot >= a_size
				loop
					l_factor := a_left.item (l_row_off + l_pivot)
					l_piv_off := l_pivot * a_size
					from
						l_col := 0
					until
						l_col >= a_size
					loop
						l_product.put (l_product.item (l_row_off + l_col) + l_factor * a_right.item (l_piv_off + l_col), l_row_off + l_col)
						l_col := l_col + 1
					end
					l_pivot := l_pivot + 1
				end
				l_row := l_row + 1
			end

			from
				l_i := 0
			until
				l_i >= a_size
			loop
				l_trace := l_trace + l_product.item (l_i * a_size + l_i)
				l_i := l_i + 1
			end

			from
				l_i := 0
			until
				l_i >= l_total
			loop
				l_sum := l_sum + l_product.item (l_i)
				l_i := l_i + 1
			end

			l_mid := a_size // 2
			create Result.make (4)
			Result.extend ("size " + a_size.out)
			Result.extend ("trace " + format_fixed_6 (l_trace))
			Result.extend ("sum " + format_fixed_6 (l_sum))
			Result.extend ("corners " + format_fixed_6 (l_product.item (0)) + " " + format_fixed_6 (l_product.item (l_mid * a_size + l_mid)) + " " + format_fixed_6 (l_product.item (l_total - 1)))
		end

end
