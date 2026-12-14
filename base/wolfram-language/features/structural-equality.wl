(* SameQ (===) checks deep structural equality across nested expressions *)
left = Node["a", {1, 2}];
right = Node["a", {1, 2}];
different = Node["a", {1, 3}];

Print[left === right];     (* True *)
Print[left === different]; (* False *)
