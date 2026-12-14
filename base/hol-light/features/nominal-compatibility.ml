(* Distinct named types with identical field shapes are incompatible nominally. *)
type account = { id : int };;
type customer = { id : int };;

let close_account (account : account) =
  Printf.sprintf "closed-%d" account.id;;

let () =
  let acc : account = { id = 1 } in
  let cust : customer = { id = 1 } in
  ignore cust;
  (* close_account cust fails at compile time: expected account, got customer. *)
  assert (close_account acc = "closed-1");
  Printf.printf "%s\n" (close_account acc);;
