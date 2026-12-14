(* OxCaml local_ promotes non-escaping allocations onto the stack *)
type pair = { left : int; right : int }

let sum_pair a b =
  let pair : pair @ local = local_ { left = a; right = b } in
  pair.left + pair.right

let escape_pair a b =
  { left = a; right = b }

let () =
  Printf.printf "%d\n" (sum_pair 4 6);
  let escaped = escape_pair 4 6 in
  Printf.printf "(%d, %d)\n" escaped.left escaped.right
