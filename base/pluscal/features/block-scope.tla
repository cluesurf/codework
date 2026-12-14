---- MODULE BlockScope ----
EXTENDS Integers
(* --algorithm BlockScope {
  variables total = 10, innerTotal = 0, pair = <<0, 0>>;
  {
    Inner: with (inner = 25) {
      innerTotal := inner;
    };
    Done: pair := <<innerTotal, total>>;
  }
} *)
====
