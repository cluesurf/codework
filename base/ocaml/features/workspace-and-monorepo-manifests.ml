(* Workspace manifest in [dune-workspace] + [dune-project] coordinating
   member packages [math-lib] and [app-bin] under one shared lockfile:
   [dune build @all && dune exec app-bin] *)
module Math_lib = struct
  let add a b = a + b
end

let () =
  let total = Math_lib.add 2 3 in
  assert (total = 5);
  Printf.printf "%d\n" total
