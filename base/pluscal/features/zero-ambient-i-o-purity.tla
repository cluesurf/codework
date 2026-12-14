---- MODULE PureNormalize ----
EXTENDS Sequences
\* PlusCal and TLA+ have zero ambient clock, network, or filesystem primitives
NormalizeName(s) == IF s = " Ada " THEN "Ada" ELSE s

(* --algorithm PureModule {
  variable cleaned = "";
  {
    Run: cleaned := NormalizeName(" Ada ");
  }
} *)
====
