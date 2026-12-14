(* Compile to portable bytecode and execute on the OCaml managed bytecode VM:
   [ocamlc bytecode-virtual-machine.ml -o hello.byte && ocamlrun ./hello.byte] *)
let () = print_endline "Hello, Ada!"
