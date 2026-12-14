---- MODULE FirstEven ----
EXTENDS Integers, Sequences
(* --algorithm FirstEven {
  variables nums = <<3, 7, 8, 10>>, found = -1;
  procedure FindEven(seq)
    variables i = 1;
  {
    Scan: while (i <= Len(seq)) {
      if (seq[i] % 2 = 0) {
        found := seq[i];
        return;
      };
      i := i + 1;
    };
    found := -1;
    return;
  }
  { Main: call FindEven(nums); }
} *)
====
