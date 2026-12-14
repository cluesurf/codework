/* Compile to portable OCaml bytecode and execute on the managed bytecode VM:
   ocamlc -pp "refmt --print binary" -impl bytecode-virtual-machine.re -o hello.byte
   ocamlrun ./hello.byte */
let () = print_endline("Hello, Ada!");
