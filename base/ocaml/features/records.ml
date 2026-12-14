type book = { title : string; pages : int }

let format_summary book =
  Printf.sprintf "%s (%d pages)" book.title book.pages

let () =
  let sicp = { title = "SICP"; pages = 657 } in
  print_endline (format_summary sicp)
