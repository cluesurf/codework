FUNCTION eval_expr, source
  COMPILE_OPT idl2
  ok = EXECUTE('result = ' + source)
  IF ~ok THEN MESSAGE, 'Evaluation failed'
  RETURN, result
END

PRINT, eval_expr('6 * 7')
PRINT, eval_expr('10 + 5 * 2')
END
