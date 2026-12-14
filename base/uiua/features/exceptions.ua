# ParsePositive throws via assert (⍤) on non-positive input; SafePositive catches with try (⍣).
ParsePositive ← |1.1 (⍤ "expected positive integer" >0 . ⋕)
SafePositive ← |1.1 ⍣(ParsePositive | 0)

Good ← SafePositive "12"
Fallback ← SafePositive "-4"

⍤ "expected 12" =12 Good
⍤ "expected fallback 0" =0 Fallback
&p [Good Fallback]
