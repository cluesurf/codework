FUNCTION lookup_updated_score, key
  COMPILE_OPT idl2
  scores = HASH('ada', 95L, 'lin', 88L, 'sam', 91L)
  scores['lin'] = 92L
  RETURN, scores[key]
END

PRINT, lookup_updated_score('lin')
PRINT, lookup_updated_score('ada')
END
