/* Compile directly to a standalone native machine-code binary:
   ocamlopt -pp "refmt --print binary" -impl native-compilation.re -o hello && ./hello
   Or build with dune: dune build --profile release ./hello.exe */
let greet = name => "Hello, " ++ name ++ "!";

let () = {
  let message = greet("Ada");
  assert(message == "Hello, Ada!");
  print_endline(message);
};
