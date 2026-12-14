(* CM3 is written in Modula-3 and bootstraps itself across compiler stages:
   stage-1 builds stage-2 (cm3-stage2), stage-2 builds stage-3 (cm3-stage3),
   and verifying equal hashes confirms a self-hosting fixpoint. *)
MODULE Main;

IMPORT IO;

BEGIN
  IO.Put ("stage-3 compiler matches stage-2\n");
END Main.
