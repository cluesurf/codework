use "code.sml";

val two_def = Define `two = Succ (Succ Zero)`;
val three_def = Define `three = Succ (Succ (Succ Zero))`;

val verify_identity = prove (
  `add_unary three Zero = three`,
  ACCEPT_TAC (SPEC `three` add_zero_right)
);

val verify_commutativity = prove (
  `add_unary two three = add_unary three two`,
  ACCEPT_TAC (SPECL [`two`, `three`] add_commutativity)
);

val _ = (
  print (thm_to_string add_zero_right ^ "\n");
  print (thm_to_string add_commutativity ^ "\n");
  print (thm_to_string verify_commutativity ^ "\n")
);
