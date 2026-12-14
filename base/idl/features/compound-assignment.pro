FUNCTION next_index, call_counter
  COMPILE_OPT idl2
  call_counter += 1L
  RETURN, 1L
END

PRO bump_slot, counts, call_counter
  COMPILE_OPT idl2
  counts[next_index(call_counter)] += 5L
END

counts = [10L, 20L]
call_counter = 0L
bump_slot, counts, call_counter
PRINT, counts, call_counter
END
