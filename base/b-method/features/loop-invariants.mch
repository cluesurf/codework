IMPLEMENTATION SumUpTo_i
REFINES SumUpTo
OPERATIONS
  total <-- sum_up_to(n) =
  VAR i IN
    i := 0;
    total := 0;
    WHILE i < n DO
      total := total + i;
      i := i + 1
    INVARIANT 0 <= i & i <= n & total = i * (i - 1) / 2
    VARIANT n - i
    END
  END
END
