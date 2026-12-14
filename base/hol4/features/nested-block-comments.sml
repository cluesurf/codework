fun activeValue () : int =
  (* Outer block comment disabling legacy arithmetic:
     val legacy = 10 + 20
     (* Inner nested block comment around experimental code:
        val broken = 1 + "not an int"
     *)
     Still inside the outer comment because nesting depth is tracked.
  *)
  42

val result = activeValue ()
