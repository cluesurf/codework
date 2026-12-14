---- MODULE GreeterLsp ----
\* TLA+ Language Server indexes operator definitions and PlusCal labels
Greet(name) == "Hello, " \o name \o "!"

(* --algorithm LspDemo {
  variable output = "";
  {
    CallGreet: output := Greet("Ada");
  }
} *)
====
