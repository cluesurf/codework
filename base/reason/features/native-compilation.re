/* Compile directly to a standalone native machine-code binary:
   ocamlopt -pp "refmt --print binary" -impl native-compilation.re -o hello && ./hello
   Or build with dune: dune build --profile release ./hello.exe */
let () = print_endline("Hello, Ada!");
