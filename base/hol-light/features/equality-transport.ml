(* SUBS transports a length-indexed property across any proven equality theorem. *)
let has_length = new_definition
  `has_length (n:num) (xs:int list) <=> (LENGTH xs = n)`;;

let transport eq_thm vec_thm =
  SUBS [eq_thm] vec_thm;;

let eq_2_plus_1 = prove
  (`2 + 1 = 3`,
   ARITH_TAC);;

let vec_thm = prove
  (`has_length (2 + 1) [&10; &20; &30]`,
   REWRITE_TAC[has_length; LENGTH] THEN ARITH_TAC);;

let transported = transport eq_2_plus_1 vec_thm;;
let unchanged = transport (REFL `3`) transported;;
