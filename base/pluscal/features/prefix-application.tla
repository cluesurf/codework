---- MODULE PrefixScaled ----
EXTENDS Integers
Add(x, y) == x + y
Mul(x, y) == x * y
ComputeScaled(a, b, c) == Mul(Add(a, b), c)

(* --algorithm Scaled {
  variable result = 0;
  {
    Run: result := ComputeScaled(3, 4, 5);
  }
} *)
====
