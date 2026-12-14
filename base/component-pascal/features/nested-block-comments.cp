MODULE NestedComments;

  PROCEDURE ActiveValue* (): INTEGER;
  BEGIN
    (* Outer block comment
       (* Inner disabled expression: RETURN 99 *)
       Outer comment continues safely *)
    RETURN 42
  END ActiveValue;

END NestedComments.
