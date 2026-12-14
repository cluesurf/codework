type user_tag
type order_tag

module Tagged_id : sig
  type 'tag t

  val make : int -> 'tag t
  val value : 'tag t -> int
end = struct
  type 'tag t = int

  let make n = n
  let value n = n
end

let find_user (id : user_tag Tagged_id.t) =
  Printf.sprintf "user#%d" (Tagged_id.value id)

(* Passing [Tagged_id.make 7 : order_tag Tagged_id.t] to [find_user] fails compilation. *)
let () =
  let user_id : user_tag Tagged_id.t = Tagged_id.make 7 in
  assert (find_user user_id = "user#7");
  print_endline (find_user user_id)
