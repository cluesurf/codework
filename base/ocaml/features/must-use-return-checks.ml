[@@@warning "@10"]

let save_record id : (bool, string) result =
  if id > 0 then Ok true else Error "invalid id"

(* A bare statement [save_record 1;] fails compilation under Warning 10
   because [(bool, string) result] is not [unit]. *)
let () =
  let status = save_record 1 in
  assert (status = Ok true);
  Printf.printf "saved=%b\n" (status = Ok true)
