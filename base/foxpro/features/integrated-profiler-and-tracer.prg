SET COVERAGE TO fib_profile.log
? fib(30)
SET COVERAGE TO
* Inspect hotspots in built-in profiler: DO (_COVERAGE) WITH "fib_profile.log"

FUNCTION fib(n)
  IF n <= 1
    RETURN n
  ENDIF
  RETURN fib(n - 1) + fib(n - 2)
ENDFUNC
