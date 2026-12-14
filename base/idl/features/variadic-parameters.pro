FUNCTION sum_all, v0, v1, v2, v3, v4, v5, v6, v7
  COMPILE_OPT idl2
  total = 0L
  FOR i = 0L, N_PARAMS() - 1L DO BEGIN
    total += SCOPE_VARFETCH('v' + STRTRIM(i, 2))
  ENDFOR
  RETURN, total
END

PRINT, sum_all(1L, 2L, 3L, 4L)
PRINT, sum_all()
END
