module CallByValue

let add_ten_locally (amount : int) : int =
  let amount = amount + 10 in
  amount

let inspect_caller () : int & int =
  let price = 50 in
  let adjusted = add_ten_locally price in
  (adjusted, price)

let verify_cbv () : Lemma (inspect_caller () == (60, 50)) = ()
