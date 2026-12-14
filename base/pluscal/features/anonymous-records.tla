---- MODULE AnonymousRecord ----
EXTENDS Integers
(* --algorithm FormatEntry {
  variables
    entry = [name |-> "Ada", score |-> 95],
    summary = "";
  {
    Run: summary := entry.name \o ": 95";
  }
} *)
====
