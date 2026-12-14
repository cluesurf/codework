10 DIM C(2, 3, 2), O(3, 2, 2)
20 LET V = 1
30 FOR I = 1 TO 2: FOR J = 1 TO 3: FOR K = 1 TO 2
40   LET C(I, J, K) = V: LET V = V + 1
50   LET O(J, I, K) = C(I, J, K)
60 NEXT K: NEXT J: NEXT I
70 PRINT O(2, 1, 2); C(1, 2, 2)
80 END
