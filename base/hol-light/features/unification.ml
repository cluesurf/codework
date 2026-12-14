(* term_unify computes a simultaneous substitution unifying two HOL terms. *)
let pair_con = `pair : num -> num -> num`;;
let node_con = `node : num -> num -> num`;;

let left_term = `pair (x:num) (node 3 (y:num))`;;
let right_term = `pair 10 (node (z:num) 20)`;;

let subst = term_unify [`x:num`; `y:num`; `z:num`] left_term right_term;;

let unified_left = vsubst subst left_term;;
let unified_right = vsubst subst right_term;;

let mismatch_failed =
  try
    ignore (term_unify [] `pair 1 2` `pair 1 3`);
    false
  with Failure _ -> true;;

let () =
  assert (unified_left = unified_right);
  assert mismatch_failed;;
