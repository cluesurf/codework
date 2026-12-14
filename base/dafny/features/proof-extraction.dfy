// Workaround: `dafny translate` / `dafny build` erases all lemmas, assertions, and specs,
// emitting executable code containing only the computational `MaxNat` function.
function MaxNat(a: nat, b: nat): nat
{
  if a >= b then a else b
}

lemma MaxGeLeft(a: nat, b: nat)
  ensures MaxNat(a, b) >= a && MaxNat(a, b) >= b
{
}

method Main() {
  MaxGeLeft(3, 8);
  var largest := MaxNat(3, 8);
  assert largest == 8;
  print largest, "\n";
}
