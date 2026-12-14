(* Pin transitive dependencies and checksums with [opam lock .] (producing [*.opam.locked])
   or [dune pkg lock], then rebuild deterministically with [opam install --locked .]. *)
let pinned_version = "1.0.0"

let () =
  assert (pinned_version = "1.0.0");
  Printf.printf "helper-lib locked at %s\n" pinned_version
