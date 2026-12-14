(* Compile directly to a standalone native executable with Critical Mass Modula-3:
   cm3
   ./ARM64_DARWIN/hello *)
MODULE Main;

IMPORT IO;

BEGIN
  IO.Put ("Hello, Ada!\n");
END Main.
