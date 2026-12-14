// Collect execution and verification coverage with the built-in CLI:
// dafny test --coverage-report:coverage coverage-instrumentation.dfy
function Classify(n: int): string
{
  if n >= 0 then
    "positive"
  else
    "negative"
}

// Running only this test records 1 hit on the positive branch and 0 on negative.
method {:test} TestPositiveBranch() {
  expect Classify(5) == "positive";
}
