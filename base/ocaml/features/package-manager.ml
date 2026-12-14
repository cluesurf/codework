(* Package manifest in [dune-project] managed with opam and dune:
     (lang dune 3.16)
     (name hello-demo)
     (generate_opam_files true)
     (package (name hello-demo))
   Build with: [dune build] *)
let () = print_endline "hello-demo built cleanly"
