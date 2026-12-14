/* Run ocamllsp (from ocaml-lsp-server) in any LSP editor:
   hovering on greet reports `string => string`
   and go-to-definition jumps directly to its binding below. */
let greet = (name: string): string => Printf.sprintf("Hello, %s!", name);

let () = {
  assert(greet("Ada") == "Hello, Ada!");
  print_endline(greet("Ada"));
};
