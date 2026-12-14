(* Eliom tierless OCaml module split into server and client artifacts *)
let%server lookup_price sku =
  match sku with
  | "book" -> 15
  | _ -> 0

let%client display_total sku qty =
  let unit_price = ~%(lookup_price) sku in
  unit_price * qty
