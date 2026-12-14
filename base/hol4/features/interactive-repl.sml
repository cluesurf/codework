(* Evaluated interactively inside the `hol` REPL; bindings persist across prompts. *)
val x = 21;
val doubled = x * 2;
val _ = print (Int.toString doubled ^ "\n");

val check = (doubled = 42);
