---- MODULE NestedBlockComments ----
EXTENDS Integers

ActiveValue ==
    (* outer comment
       (* inner disabled expression: 1 + 2 *)
       still inside outer comment *)
    42
====
