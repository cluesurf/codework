(* Slot # places the piped value into any argument position *)
subtract[left_, right_] := left - right;

remainingFrom[value_] := value // (subtract[100, #] &);

Print[remainingFrom[10]]; (* 90 *)
Print[remainingFrom[35]]; (* 65 *)
