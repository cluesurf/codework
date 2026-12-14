FUNCTION safe_divides, divisor, dividend
  COMPILE_OPT idl2
  RETURN, (divisor NE 0L) && ((dividend MOD divisor) EQ 0L)
END

FUNCTION probe_side_effect, probe_count
  COMPILE_OPT idl2
  probe_count += 1L
  RETURN, 1B
END

probe_count = 0L
PRINT, safe_divides(0L, 10L)
short_result = 1B || probe_side_effect(probe_count)
PRINT, short_result, probe_count
END
