---- MODULE RecordSign ----
EXTENDS Integers, Sequences
(* --algorithm RecordSign {
  variables n = -4, log = <<>>;
  {
    Branch: if (n > 0) {
      log := Append(log, "pos");
    } else if (n = 0) {
      log := Append(log, "zero");
    } else {
      log := Append(log, "neg");
    }
  }
} *)
====
