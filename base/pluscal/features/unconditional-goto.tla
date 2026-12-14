---- MODULE GotoCleanup ----
(* --algorithm Process {
  variables ok1 = TRUE, ok2 = FALSE, cleaned = FALSE;
  {
    Step1: if (~ok1) { goto Cleanup; };
    Step2: if (~ok2) { goto Cleanup; };
    Cleanup: cleaned := TRUE;
  }
} *)
====
