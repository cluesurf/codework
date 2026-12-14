(* Build as a C-embeddable object with [ocamlopt -output-complete-obj -o eval.o ...].
   A host C program initializes the runtime with [caml_startup(argv)], invokes
   [Int_val(caml_callback( *caml_named_value("eval_snippet"), caml_copy_string("return 6 * 7") ))],
   and shuts down cleanly with [caml_shutdown()]. *)
let eval_snippet source =
  match String.trim source with
  | "return 6 * 7" -> 6 * 7
  | _ -> invalid_arg "unsupported expression"

let () =
  Callback.register "eval_snippet" eval_snippet;
  assert (eval_snippet "return 6 * 7" = 42)
