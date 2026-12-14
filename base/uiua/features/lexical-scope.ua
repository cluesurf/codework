# AddBase resolves Base from its enclosing definition rather than the caller's module.
Base ← 10
AddBase ← |1.1 + Base

┌─╴Caller
  Base ← 100
  Run ← |0.1 AddBase 5
└─╴

Result ← Caller~Run
⍤ "lexical Base = 10 should give 15" =15 Result
&p Result
