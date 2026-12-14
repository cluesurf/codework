/* The built-in PROFILER system handle records execution timings without external tools */
FUNCTION fib RETURNS INTEGER (INPUT n AS INTEGER):
    IF n <= 1 THEN RETURN n.
    RETURN fib(n - 1) + fib(n - 2).
END FUNCTION.

DEFINE VARIABLE resultVal AS INTEGER NO-UNDO.

PROFILER:ENABLED   = TRUE.
PROFILER:FILE-NAME = "fib.prof".
PROFILER:PROFILING = TRUE.

resultVal = fib(30).

PROFILER:PROFILING = FALSE.
PROFILER:WRITE-DATA().
PROFILER:ENABLED   = FALSE.

PUT UNFORMATTED "fib(30)=" STRING(resultVal) SKIP.
