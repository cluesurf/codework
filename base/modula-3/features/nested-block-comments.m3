MODULE NestedBlockComments;

PROCEDURE ActiveValue (): INTEGER =
BEGIN
  (* Outer comment containing an inner comment:
     (* Disabled expression: RETURN 0; *)
     The outer comment stays open until this closing delimiter. *)
  RETURN 42;
END ActiveValue;

BEGIN
  EVAL ActiveValue ();
END NestedBlockComments.
