(* Holmake reads the companion Holmakefile in the project directory:
     EXTRA_CLEANS = greet-cli
     greet-cli: greet.sml
         polyc -o greet-cli greet.sml
   Running `Holmake greet-cli` resolves theory dependencies and builds the target. *)

structure GreetCli =
struct
  fun greeting (name : string) : string =
    "Hello, " ^ name ^ "!"

  fun main () : unit =
    print (greeting "Ada" ^ "\n")
end
