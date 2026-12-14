// Compile with profiling/debug hooks: hbmk2 -b fib.prg
FUNCTION Fib( n )
   IF n <= 1
      RETURN n
   ENDIF
   RETURN Fib( n - 1 ) + Fib( n - 2 )

PROCEDURE Main()
   LOCAL nStart := Seconds()
   LOCAL nResult := Fib( 30 )
   ? ProcName( 0 ), nResult, Seconds() - nStart
   RETURN
