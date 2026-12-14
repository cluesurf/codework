%{
type node = { label : string; mutable next : node option }

let verify_gc () =
  let tail = { label = "tail"; next = None } in
  let middle = { label = "middle"; next = Some tail } in
  let head = { label = "head"; next = Some middle } in
  let () =
    let a = { label = "orphanA"; next = None } in
    let b = { label = "orphanB"; next = Some a } in
    a.next <- Some b
  in
  Gc.full_major ();
  head.label
%}

%token EOF
%start <string> prog
%%

prog:
  | EOF { verify_gc () }
