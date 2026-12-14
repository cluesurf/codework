10 REM Change OPTION BASE between 0 and 1 to shift array indexing
20 OPTION BASE 0
30 DIM V(2)
40 LET V(0) = 10: LET V(1) = 20: LET V(2) = 30
50 PRINT "0-ORIGIN V(1) ="; V(1)
60 REM Under OPTION BASE 1, V(1) holds the first element (10)
70 END
