(* Interactive tactics discharge subgoals and assemble a kernel-checked theorem. *)
let ADD_ZERO_RIGHT = prove
  (`!n. n + 0 = n`,
   INDUCT_TAC THEN
   ASM_REWRITE_TAC[ADD_CLAUSES]);;

(* Equivalent interactive goalstack script:
     g `!n. n + 0 = n`;;
     e INDUCT_TAC;;
     e (ASM_REWRITE_TAC[ADD_CLAUSES]);;
     let th = top_thm ();; *)
