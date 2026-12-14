(* Records provide named immutable fields with dot-notation projection. *)
type book = {
  title : string;
  pages : int;
};;

let summarize book =
  Printf.sprintf "%s (%d pages)" book.title book.pages;;

let () =
  let sicp = { title = "SICP"; pages = 657 } in
  assert (summarize sicp = "SICP (657 pages)");
  Printf.printf "%s\n" (summarize sicp);;
