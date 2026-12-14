(* Modules act as namespaces so identically named format functions never collide. *)
module Csv = struct
  let format items = String.concat "," items
end;;

module Tsv = struct
  let format items = String.concat "\t" items
end;;

let () =
  let csv_line = Csv.format ["a"; "b"] in
  let tsv_line = Tsv.format ["a"; "b"] in
  assert (csv_line = "a,b");
  assert (tsv_line = "a\tb");
  Printf.printf "%s | %s\n" csv_line tsv_line;;
