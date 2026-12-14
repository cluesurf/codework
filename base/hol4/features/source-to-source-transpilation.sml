open HolKernel boolLib bossLib stringTheory EmitML basis_emitTheory;

val greet_def = Define `
  greet (name : string) : string = STRCAT "Hello, " (STRCAT name "!")
`;

val greet_ada = prove (
  ``greet "Ada" = "Hello, Ada!"``,
  EVAL_TAC
);

(* EmitML transpiles typed HOL4 functions into readable Standard ML source files. *)
fun emitGreetSource (outputDir : string) : unit =
  EmitML.emitML outputDir ("greet", [EmitML.DEFN greet_def]);
