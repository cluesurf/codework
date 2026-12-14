(* Heterogeneous fixed-arity tuples pack mixed types without a named declaration. *)
let record = ("Ada", 1843);;
let name = fst record;;
let year = snd record;;

let () =
  assert (name = "Ada");
  assert (year = 1843);
  Printf.printf "%s, %d\n" name year;;
