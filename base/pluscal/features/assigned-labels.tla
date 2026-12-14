---- MODULE AssignedTarget ----
EXTENDS Integers
(* --algorithm DispatchLabel {
  variables mode = 2, target = "", result = 0;
  {
    Pick: target := IF mode = 1 THEN "L200" ELSE "L300";
    Jump: if (target = "L200") { goto L200; } else { goto L300; };
    L200: result := 200; goto Done;
    L300: result := 300;
    Done: skip;
  }
} *)
====
