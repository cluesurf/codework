---- MODULE BooleanValues ----
(* --algorithm Flags {
  variables isReady = TRUE, hasError = FALSE, ok = FALSE, bad = FALSE;
  {
    Eval:
      ok  := isReady /\ ~hasError;
      bad := ~isReady \/ hasError;
  }
} *)
====
