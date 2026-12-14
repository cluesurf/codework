(* Standard ML uses ^ exclusively for string concatenation, distinct from +. *)
val first = "Ada"
val last = "Lovelace"
val fullName = first ^ " " ^ last
val versionTag = "v" ^ "2"

val () =
  print (fullName ^ " (" ^ versionTag ^ ")\n")
