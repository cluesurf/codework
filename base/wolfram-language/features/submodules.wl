(* Nested subcontexts organize tests beside a package without running on import *)
BeginPackage["Math`"];
square::usage = "square[x] returns x^2.";
Begin["`Private`"];
square[x_] := x * x;
End[];
EndPackage[];

BeginPackage["Math`Test`"];
runTests::usage = "runTests[] runs Math` verification tests on demand.";
Begin["`Private`"];
runTests[] := TestReport[{
  VerificationTest[Math`square[5], 25],
  VerificationTest[Math`square[-3], 9]
}]["AllTestsSucceeded"];
End[];
EndPackage[];

Print[Math`square[5]];       (* 25 *)
Print[Math`Test`runTests[]]; (* True *)
