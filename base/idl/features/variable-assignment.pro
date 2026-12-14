FUNCTION compute_score
  COMPILE_OPT idl2
  score = 10L
  score = score + 15L
  score = 40L
  RETURN, score
END

PRINT, compute_score()
END
