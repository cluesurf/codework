FUNCTION classify, temp
  COMPILE_OPT idl2
  tier = (temp GE 30) ? 'hot' : ((temp GE 15) ? 'mild' : 'cold')
  RETURN, tier
END

PRINT, classify(32)
PRINT, classify(20)
PRINT, classify(5)
END
