(* OCaml built-in range patterns (c1..c2) match inclusive char byte intervals. *)
let grade score =
  if score < 0 || score > 100 then invalid_arg "score out of range"
  else
    match Char.chr score with
    | '\090' .. '\100' -> "A"
    | '\080' .. '\089' -> "B"
    | '\000' .. '\079' -> "C"
    | _ -> invalid_arg "score out of range"

let () =
  assert (grade 95 = "A");
  assert (grade 80 = "B");
  assert (grade 65 = "C");
  Printf.printf "%s, %s, %s\n" (grade 95) (grade 80) (grade 65)
