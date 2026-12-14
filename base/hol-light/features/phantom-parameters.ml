(* Phantom type parameter 'tag distinguishes IDs statically with zero runtime cost. *)
type user_tag;;
type order_tag;;

type 'tag tagged_id = Tagged_id of int;;

let make_user_id value : user_tag tagged_id = Tagged_id value;;
let make_order_id value : order_tag tagged_id = Tagged_id value;;

let find_user (Tagged_id value : user_tag tagged_id) =
  Printf.sprintf "user#%d" value;;

let () =
  let user_id = make_user_id 7 in
  let order_id = make_order_id 7 in
  ignore order_id;
  (* find_user order_id fails at compile time: expected user_tag tagged_id. *)
  assert (find_user user_id = "user#7");
  Printf.printf "%s\n" (find_user user_id);;
