MACHINE InferredSum
OPERATIONS
  res <-- sumDoubled =
  BEGIN
    LET nums, doubled BE
      nums = [1, 2, 3] &
      doubled = %i.(i : 1..3 | nums(i) * 2)
    IN
      res := SIGMA(i).(i : 1..3 | doubled(i))
    END
  END
END
