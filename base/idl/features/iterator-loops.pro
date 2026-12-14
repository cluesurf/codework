FUNCTION total_chars, words
  COMPILE_OPT idl2
  total = 0L
  FOREACH word, words DO BEGIN
    total += STRLEN(word)
  ENDFOREACH
  RETURN, total
END

PRINT, total_chars(['ant', 'bear', 'cat'])
PRINT, total_chars(LIST())
END
