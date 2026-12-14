(* Dune executable target in [bin/dune]:
     (executable
      (public_name greet-cli)
      (name main))
   Build and run with: [dune build && dune exec greet-cli -- Ada] *)
let () =
  let name = if Array.length Sys.argv > 1 then Sys.argv.(1) else "Ada" in
  Printf.printf "Hello, %s!\n" name
