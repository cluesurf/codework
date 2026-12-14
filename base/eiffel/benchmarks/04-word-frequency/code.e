note
	description: "Word frequency counter in Eiffel."

class
	CODE

feature {NONE} -- Sorting

	precedes (a_left, a_right: TUPLE [word: STRING; count: INTEGER_64]): BOOLEAN
		do
			if a_left.count /= a_right.count then
				Result := a_left.count > a_right.count
			else
				Result := a_left.word < a_right.word
			end
		end

	quicksort (a_list: ARRAYED_LIST [TUPLE [word: STRING; count: INTEGER_64]]; a_lo, a_hi: INTEGER)
		local
			l_i, l_j: INTEGER
			l_pivot, l_tmp: TUPLE [word: STRING; count: INTEGER_64]
		do
			l_i := a_lo
			l_j := a_hi
			l_pivot := a_list.i_th ((a_lo + a_hi) // 2)
			from
			until
				l_i > l_j
			loop
				from
				until
					not precedes (a_list.i_th (l_i), l_pivot)
				loop
					l_i := l_i + 1
				end
				from
				until
					not precedes (l_pivot, a_list.i_th (l_j))
				loop
					l_j := l_j - 1
				end
				if l_i <= l_j then
					l_tmp := a_list.i_th (l_i)
					a_list.put_i_th (a_list.i_th (l_j), l_i)
					a_list.put_i_th (l_tmp, l_j)
					l_i := l_i + 1
					l_j := l_j - 1
				end
			end
			if a_lo < l_j then
				quicksort (a_list, a_lo, l_j)
			end
			if l_i < a_hi then
				quicksort (a_list, l_i, a_hi)
			end
		end

feature -- Computation

	count_words (a_raw: STRING; a_top_n: INTEGER): ARRAYED_LIST [STRING]
			-- Count ASCII lowercase words in `a_raw` and return top `a_top_n` plus summary.
		local
			l_counts: HASH_TABLE [INTEGER_64, STRING]
			l_entries: ARRAYED_LIST [TUPLE [word: STRING; count: INTEGER_64]]
			l_buf, l_word: STRING
			l_i, l_len, l_code, l_limit: INTEGER
			l_total: INTEGER_64
		do
			create l_counts.make (1024)
			create l_buf.make (32)
			l_len := a_raw.count

			from
				l_i := 1
			until
				l_i > l_len + 1
			loop
				if l_i <= l_len then
					l_code := a_raw.item (l_i).code
				else
					l_code := 0
				end
				if l_code >= 65 and l_code <= 90 then
					l_buf.append_character ((l_code + 32).to_character_8)
				elseif l_code >= 97 and l_code <= 122 then
					l_buf.append_character (l_code.to_character_8)
				elseif l_buf.count > 0 then
					l_word := l_buf.twin
					l_buf.wipe_out
					l_total := l_total + 1
					l_counts.force (l_counts.item (l_word) + 1, l_word)
				end
				l_i := l_i + 1
			end

			create l_entries.make (l_counts.count)
			from
				l_counts.start
			until
				l_counts.after
			loop
				l_entries.extend ([l_counts.key_for_iteration, l_counts.item_for_iteration])
				l_counts.forth
			end

			if l_entries.count > 1 then
				quicksort (l_entries, 1, l_entries.count)
			end

			l_limit := a_top_n.max (0).min (l_entries.count)
			create Result.make (l_limit + 1)
			from
				l_i := 1
			until
				l_i > l_limit
			loop
				Result.extend (l_entries.i_th (l_i).word + " " + l_entries.i_th (l_i).count.out)
				l_i := l_i + 1
			end
			Result.extend ("total " + l_total.out + " unique " + l_entries.count.out)
		end

end
