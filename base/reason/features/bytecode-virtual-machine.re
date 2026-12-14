/* Compile to portable OCaml bytecode and execute on the managed bytecode VM:
   ocamlc -pp "refmt --print binary" -impl bytecode-virtual-machine.re -o hello.byte
   ocamlrun ./hello.byte */
let greet = name => "Hello, " ++ name ++ "!";

let () = {
  let message = greet("Ada");
  assert(message == "Hello, Ada!");
  print_endline(message);
};
