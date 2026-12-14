MACHINE FirstOrDefault(T)
OPERATIONS
  res <-- firstOrDefault(items, fallback) =
  PRE items : seq(T) & fallback : T
  THEN
    IF items /= [] THEN
      res := first(items)
    ELSE
      res := fallback
    END
  END
END
