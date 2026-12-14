FUNCTION fib, n
  COMPILE_OPT idl2
  IF n LE 1L THEN RETURN, n
  RETURN, fib(n - 1L) + fib(n - 2L)
END

PRO profile_fib
  COMPILE_OPT idl2
  PROFILER
  result = fib(30L)
  PROFILER, /REPORT
  PROFILER, /RESET
  PRINT, result
END

profile_fib
END
