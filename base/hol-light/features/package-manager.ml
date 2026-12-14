(* Library: HOL Light packages use opam + dune manifests:
     dune-project: (lang dune 3.16) (name hello-demo)
     hello-demo.opam: opam-version: "2.0" depends: ["ocaml" "dune" "hol_light"]
   Build with: dune build *)
module Hello_demo = struct
  let package_name = "hello-demo"
  let greet () = Printf.sprintf "Hello from %s!" package_name
end;;

let () =
  assert (Hello_demo.package_name = "hello-demo");
  print_endline (Hello_demo.greet ());;
