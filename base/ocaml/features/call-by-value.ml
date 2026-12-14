let add_ten_locally amount =
  let amount = amount + 10 in
  amount

let () =
  let price = ref 50 in
  let updated = add_ten_locally !price in
  assert (updated = 60);
  assert (!price = 50);
  Printf.printf "returned=%d, caller=%d\n" updated !price
