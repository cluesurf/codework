(* Standard ML LSP servers (such as Millet) and hol4-mode provide hover
   signatures and go-to-definition across HOL4 .sml theory scripts. *)
structure Greeting =
struct
  fun greet (name : string) : string =
    "Hello, " ^ name ^ "!"

  val sample : string = greet "Ada"
end

val checked = (Greeting.sample = "Hello, Ada!")
