(* OxCaml locality mode rejects closures capturing a local capability outside scope *)
type file = { read_line : unit -> string }

let with_file (body : file @ local -> string) =
  let handle : file @ local = { read_line = (fun () -> "ok") } in
  body handle

let line = with_file (fun file -> file.read_line ())

(* Compile-time locality capture error:
   let leaked = with_file (fun file -> fun () -> file.read_line ()) *)
let () = print_endline line
