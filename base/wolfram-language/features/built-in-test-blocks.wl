(* VerificationTest and TestReport run inline unit tests with zero external setup *)
add[a_, b_] := a + b;

report = TestReport[{
  VerificationTest[add[2, 3], 5, TestID -> "adds integers"]
}];

Print[report["AllTestsSucceeded"]];   (* True *)
Print[report["TestsSucceededCount"]]; (* 1 *)
