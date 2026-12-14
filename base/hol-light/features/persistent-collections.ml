(* Immutable lists share unchanged structure across derived versions. *)
let derive_version base item =
  let next = base @ [item] in
  (base, next);;

let () =
  let base = [1; 2; 3] in
  let original, next = derive_version base 4 in
  assert (original = [1; 2; 3]);
  assert (next = [1; 2; 3; 4]);
  let prepended = 0 :: base in
  assert (List.tl prepended == base);
  Printf.printf "base_len=%d next_len=%d\n" (List.length original) (List.length next);;
