(* Set live global state inside the Interlisp image *)
(SETQ SESSION-COUNTER 42)

(* Snapshot the entire heap image to disk *)
(SYSOUT (QUOTE "session.sysout"))

(* Resuming from session.sysout preserves SESSION-COUNTER = 42 *)
(PRINT SESSION-COUNTER)
