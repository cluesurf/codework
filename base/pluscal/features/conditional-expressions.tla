---- MODULE TempTier ----
EXTENDS Integers
(* --algorithm TempTier {
  variables temp = 22,
            tier = IF temp >= 30 THEN "hot"
                   ELSE IF temp >= 15 THEN "mild"
                   ELSE "cold";
  {
    Done: skip;
  }
} *)
====
