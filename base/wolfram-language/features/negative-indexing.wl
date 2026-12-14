(* Negative part indices count backward from the end of a list *)
tailPair[items_List] := {items[[-1]], items[[-2]]};

Print[tailPair[{10, 20, 30, 40, 50}]]; (* {50, 40} *)
