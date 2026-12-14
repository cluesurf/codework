(* Backtick suffixes mark inexact precision while SetPrecision and Rationalize yield exact rationals *)
exactHalf = SetPrecision[0.5, Infinity];
inexactThree = 3`;
preciseHalf = 0.5`30;
exactSum = Rationalize[0.1] + Rationalize[0.2];

Print[{ExactNumberQ[exactHalf], exactHalf}];       (* {True, 1/2} *)
Print[{ExactNumberQ[inexactThree], inexactThree}]; (* {False, 3.} *)
Print[Precision[preciseHalf]];                     (* 30. *)
Print[exactSum];                                   (* 3/10 *)
