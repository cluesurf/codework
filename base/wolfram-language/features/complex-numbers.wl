(* Complex arithmetic uses built-in imaginary unit I natively *)
first = 3 + 4 I;
second = 1 - 2 I;

Print[first + second]; (* 4 + 2 I *)
Print[first * second]; (* 11 - 2 I *)
Print[N[Abs[first]]];  (* 5. *)
