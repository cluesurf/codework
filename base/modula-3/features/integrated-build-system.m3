(* Standard m3makefile in src/m3makefile:
   import ("libm3")
   implementation ("Main")
   program ("greet-cli")

   Build natively with the built-in CM3 driver:
   cm3 *)
MODULE Main;

IMPORT IO;

BEGIN
  IO.Put ("Hello from greet-cli!\n");
END Main.
