MACHINE StructuralEq
DEFINITIONS
  Node == struct(label : STRING, items : seq(INT))
OPERATIONS
  same <-- compareNodes =
  BEGIN
    LET left, right BE
      left = rec(label : "a", items : [1, 2]) &
      right = rec(label : "a", items : [1, 2])
    IN
      same := bool(left = right)
    END
  END
END
