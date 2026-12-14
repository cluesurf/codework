FUNCTION tail_pair, items
  COMPILE_OPT idl2
  RETURN, [items[-1], items[-2]]
END

PRINT, tail_pair([10L, 20L, 30L, 40L, 50L])
END
