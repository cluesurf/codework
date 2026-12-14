FUNCTION dynamic_sequence
  COMPILE_OPT idl2
  slot = 10L
  sum_val = slot + 5L
  slot = 'ten'
  text_len = STRLEN(slot)
  RETURN, [sum_val, text_len]
END

PRINT, dynamic_sequence()
END
