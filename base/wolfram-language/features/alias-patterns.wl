(* Pattern alias whole : {x_, y_} binds both the full pair and its parts *)
inspect[whole : {x_, y_}] := {x + y, whole};

Print[inspect[{3, 7}]]; (* {10, {3, 7}} *)
Print[inspect[{0, 5}]]; (* {5, {0, 5}} *)
