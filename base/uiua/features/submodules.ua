# Nest a Test submodule inside Math so tests live in the same file without running on import.
┌─╴Math
  Square ← |1.1 ×.

  ┌─╴Test
    Run ← |0.1 (
      ⍤ "Square 5 should be 25" =25 Square 5
      "passed"
    )
  └─╴
└─╴

Result ← Math~Square 5
Status ← Math~Test~Run
⍤ "expected 25" =25 Result
&p {Result Status}
