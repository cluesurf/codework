note
	description: "S-expression evaluator in Eiffel."

class
	CODE

feature {NONE} -- State

	position: INTEGER

	last_error: STRING
		attribute
			create Result.make_empty
		end

feature {NONE} -- Helpers

	is_finite (a_value: REAL_64): BOOLEAN
		do
			Result := not a_value.is_nan and not a_value.is_infinite
		end

	format_fixed_6 (a_value: REAL_64): STRING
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

	is_digits (a_text: STRING): BOOLEAN
		local
			l_i, l_c: INTEGER
		do
			if not a_text.is_empty then
				Result := True
				from
					l_i := 1
				until
					l_i > a_text.count or not Result
				loop
					l_c := a_text.item (l_i).code
					if l_c < 48 or l_c > 57 then
						Result := False
					end
					l_i := l_i + 1
				end
			end
		end

	is_number_token (a_token: STRING): BOOLEAN
		local
			l_body, l_whole, l_frac: STRING
			l_dot: INTEGER
		do
			if not a_token.is_empty then
				if a_token.item (1) = '-' then
					l_body := a_token.substring (2, a_token.count)
				else
					l_body := a_token
				end
				l_dot := l_body.index_of ('.', 1)
				if l_dot = 0 then
					Result := is_digits (l_body)
				else
					l_whole := l_body.substring (1, l_dot - 1)
					l_frac := l_body.substring (l_dot + 1, l_body.count)
					Result := l_frac.index_of ('.', 1) = 0 and then is_digits (l_whole) and then is_digits (l_frac)
				end
			end
		end

	is_identifier (a_token: STRING): BOOLEAN
		local
			l_i, l_c: INTEGER
		do
			if not a_token.is_empty then
				l_c := a_token.item (1).code
				if (l_c >= 65 and l_c <= 90) or (l_c >= 97 and l_c <= 122) or l_c = 95 then
					Result := True
					from
						l_i := 2
					until
						l_i > a_token.count or not Result
					loop
						l_c := a_token.item (l_i).code
						if not ((l_c >= 65 and l_c <= 90) or (l_c >= 97 and l_c <= 122) or (l_c >= 48 and l_c <= 57) or l_c = 95) then
							Result := False
						end
						l_i := l_i + 1
					end
				end
			end
		end

	tokenize (a_line: STRING): ARRAYED_LIST [STRING]
		local
			l_i, l_n, l_start: INTEGER
			l_ch: CHARACTER_8
		do
			create Result.make (32)
			l_n := a_line.count
			from
				l_i := 1
			until
				l_i > l_n
			loop
				l_ch := a_line.item (l_i)
				if l_ch = ' ' or l_ch = '%T' or l_ch = '%R' or l_ch = '%N' then
					l_i := l_i + 1
				elseif l_ch = '(' or l_ch = ')' then
					Result.extend (l_ch.out)
					l_i := l_i + 1
				else
					l_start := l_i
					from
					until
						l_i > l_n or else (a_line.item (l_i) = ' ' or a_line.item (l_i) = '%T' or a_line.item (l_i) = '%R' or a_line.item (l_i) = '%N' or a_line.item (l_i) = '(' or a_line.item (l_i) = ')')
					loop
						l_i := l_i + 1
					end
					Result.extend (a_line.substring (l_start, l_i - 1))
				end
			end
		end

	eval_expr (a_tokens: ARRAYED_LIST [STRING]; a_env: ARRAYED_LIST [TUPLE [name: STRING; val: REAL_64]]): REAL_64
		local
			l_tok, l_head, l_ident, l_fn: STRING
			l_k, l_expected: INTEGER
			l_found: BOOLEAN
			l_val, l_out, l_a, l_b: REAL_64
			l_args: ARRAYED_LIST [REAL_64]
		do
			if position > a_tokens.count then
				last_error := "syntax_error"
			else
				l_tok := a_tokens.i_th (position)
				position := position + 1
				if l_tok.same_string (")") then
					last_error := "syntax_error"
				elseif not l_tok.same_string ("(") then
					if is_number_token (l_tok) then
						Result := l_tok.to_double
					elseif is_identifier (l_tok) then
						from
							l_k := a_env.count
						until
							l_k < 1 or l_found
						loop
							if a_env.i_th (l_k).name.same_string (l_tok) then
								Result := a_env.i_th (l_k).val
								l_found := True
							end
							l_k := l_k - 1
						end
						if not l_found then
							last_error := "unbound_variable"
						end
					else
						last_error := "syntax_error"
					end
				elseif position > a_tokens.count or else a_tokens.i_th (position).same_string (")") then
					last_error := "syntax_error"
				else
					l_head := a_tokens.i_th (position)
					position := position + 1
					if l_head.same_string ("let") then
						if position > a_tokens.count then
							last_error := "syntax_error"
						else
							l_ident := a_tokens.i_th (position)
							position := position + 1
							if not is_identifier (l_ident) then
								last_error := "syntax_error"
							else
								l_val := eval_expr (a_tokens, a_env)
								if last_error.is_empty then
									a_env.extend ([l_ident, l_val])
									Result := eval_expr (a_tokens, a_env)
									a_env.go_i_th (a_env.count)
									a_env.remove
									if last_error.is_empty then
										if position > a_tokens.count or else not a_tokens.i_th (position).same_string (")") then
											last_error := "syntax_error"
										else
											position := position + 1
										end
									end
								end
							end
						end
					elseif l_head.same_string ("call") then
						if position > a_tokens.count then
							last_error := "syntax_error"
						else
							l_fn := a_tokens.i_th (position)
							position := position + 1
							if not is_identifier (l_fn) then
								last_error := "syntax_error"
							else
								create l_args.make (4)
								from
								until
									position > a_tokens.count or else a_tokens.i_th (position).same_string (")") or else not last_error.is_empty
								loop
									l_val := eval_expr (a_tokens, a_env)
									if last_error.is_empty then
										l_args.extend (l_val)
									end
								end
								if last_error.is_empty then
									if position > a_tokens.count or else not a_tokens.i_th (position).same_string (")") then
										last_error := "syntax_error"
									else
										position := position + 1
										if l_fn.same_string ("abs") then
											l_expected := 1
										elseif l_fn.same_string ("min") or l_fn.same_string ("max") or l_fn.same_string ("pow") then
											l_expected := 2
										elseif l_fn.same_string ("clamp") then
											l_expected := 3
										else
											l_expected := -1
										end
										if l_expected < 0 then
											last_error := "unknown_function"
										elseif l_args.count /= l_expected then
											last_error := "arity_mismatch"
										else
											if l_fn.same_string ("abs") then
												l_out := l_args.i_th (1).abs
											elseif l_fn.same_string ("min") then
												l_out := l_args.i_th (1).min (l_args.i_th (2))
											elseif l_fn.same_string ("max") then
												l_out := l_args.i_th (1).max (l_args.i_th (2))
											elseif l_fn.same_string ("pow") then
												l_a := l_args.i_th (1)
												l_b := l_args.i_th (2)
												if (l_a = 0.0 and l_b < 0.0) or (l_a < 0.0 and l_b /= l_b.floor_real_64) then
													last_error := "division_by_zero"
												else
													l_out := l_a ^ l_b
												end
											else
												l_out := l_args.i_th (1).max (l_args.i_th (2)).min (l_args.i_th (3))
											end
											if last_error.is_empty then
												if not is_finite (l_out) then
													last_error := "division_by_zero"
												else
													Result := l_out
												end
											end
										end
									end
								end
							end
						end
					elseif l_head.same_string ("neg") or l_head.same_string ("+") or l_head.same_string ("-") or l_head.same_string ("*") or l_head.same_string ("/") then
						create l_args.make (4)
						from
						until
							position > a_tokens.count or else a_tokens.i_th (position).same_string (")") or else not last_error.is_empty
						loop
							l_val := eval_expr (a_tokens, a_env)
							if last_error.is_empty then
								l_args.extend (l_val)
							end
						end
						if last_error.is_empty then
							if position > a_tokens.count or else not a_tokens.i_th (position).same_string (")") then
								last_error := "syntax_error"
							else
								position := position + 1
								if l_head.same_string ("neg") then
									if l_args.count /= 1 then
										last_error := "arity_mismatch"
									else
										Result := -l_args.i_th (1)
									end
								elseif l_args.count /= 2 then
									last_error := "arity_mismatch"
								else
									l_a := l_args.i_th (1)
									l_b := l_args.i_th (2)
									if l_head.same_string ("+") then
										l_out := l_a + l_b
									elseif l_head.same_string ("-") then
										l_out := l_a - l_b
									elseif l_head.same_string ("*") then
										l_out := l_a * l_b
									elseif l_b = 0.0 then
										last_error := "division_by_zero"
									else
										l_out := l_a / l_b
									end
									if last_error.is_empty then
										if not is_finite (l_out) then
											last_error := "division_by_zero"
										else
											Result := l_out
										end
									end
								end
							end
						end
					else
						last_error := "syntax_error"
					end
				end
			end
		end

feature -- Computation

	evaluate_lines (a_content: STRING): ARRAYED_LIST [STRING]
			-- Evaluate every non-empty, non-comment S-expression line in `a_content`.
		local
			l_raw_lines: LIST [STRING]
			l_line: STRING
			l_tokens: ARRAYED_LIST [STRING]
			l_env: ARRAYED_LIST [TUPLE [name: STRING; val: REAL_64]]
			l_val: REAL_64
		do
			create Result.make (64)
			l_raw_lines := a_content.split ('%N')
			across l_raw_lines as ic loop
				l_line := ic.item.twin
				l_line.left_adjust
				l_line.right_adjust
				if not l_line.is_empty and then l_line.item (1) /= '#' then
					l_tokens := tokenize (l_line)
					create l_env.make (16)
					position := 1
					last_error := ""
					l_val := eval_expr (l_tokens, l_env)
					if not last_error.is_empty then
						Result.extend ("error " + last_error)
					elseif position <= l_tokens.count then
						Result.extend ("error syntax_error")
					else
						Result.extend ("ok " + format_fixed_6 (l_val))
					end
				end
			end
		end

end
