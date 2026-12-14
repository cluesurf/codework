DIM greeting AS STRING
greeting = "Hello, " + CHR$(34) + "world" + CHR$(34) + CHR$(10)
PRINT "Length:"; LEN(greeting); "Ends LF:"; (RIGHT$(greeting, 1) = CHR$(10))
PRINT greeting;
