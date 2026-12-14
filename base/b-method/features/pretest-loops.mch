IMPLEMENTATION Halvings_i
REFINES Halvings
OPERATIONS
  steps <-- halvings(n) =
  VAR cur IN
    cur := n;
    steps := 0;
    WHILE cur > 1 DO
      cur := cur / 2;
      steps := steps + 1
    INVARIANT cur >= 1 & steps >= 0
    VARIANT cur
    END
  END
END
