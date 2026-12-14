(* Wolfram block comments track nesting depth cleanly *)
activeValue[] := (
  (* outer block comment disabling an older branch:
     (* inner block comment around disabled sum: 100 + 200 *)
     fallback = 0;
  *)
  42
);

Print[activeValue[]]; (* 42 *)
