type account = { id : int }
type customer = { id : int }

let close_account (account : account) =
  Printf.sprintf "closed-%d" account.id

(* Passing [{ id = 1 } : customer] to [close_account] is a compile-time type error
   even though both records share the exact same field shape. *)
let () =
  let account : account = { id = 1 } in
  assert (close_account account = "closed-1");
  print_endline (close_account account)
