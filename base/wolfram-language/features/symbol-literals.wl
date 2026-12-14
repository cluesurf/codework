(* Bare symbols are first-class interned values compared by identity *)
left = ready;
right = ready;
other = paused;

Print[left === right]; (* True *)
Print[left === other]; (* False *)
Print[Head[left]];     (* Symbol *)
