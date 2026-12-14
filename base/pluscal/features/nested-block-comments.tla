---- MODULE ActiveValue ----
EXTENDS Integers
(* --algorithm ActiveValue {
  variable result = 0;
  {
    (* Outer block comment disabling old logic:
       (* Inner block comment around removed draft:
          result := 10;
       *)
       result := 20;
    *)
    Assign: result := 42;
  }
} *)
====
