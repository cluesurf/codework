(* Arguments are evaluated by value; local rebinding never mutates the caller. *)
let add_ten_locally amount =
  let amount = amount + 10 in
  amount;;

let () =
  let price = 50 in
  let raised = add_ten_locally price in
  assert (raised = 60);
  assert (price = 50);
  assert (add_ten_locally 0 = 10);
  Printf.printf "returned=%d price=%d\n" raised price;;
