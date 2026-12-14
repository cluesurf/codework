(* Uses the standard Seq lazy iterator protocol over collections. *)
let total_chars words =
  let total = ref 0 in
  Seq.iter (fun word -> total := !total + String.length word) (List.to_seq words);
  !total

let () =
  assert (total_chars [ "ant"; "bear"; "cat" ] = 10);
  assert (total_chars [] = 0);
  Printf.printf "%d\n" (total_chars [ "ant"; "bear"; "cat" ])
