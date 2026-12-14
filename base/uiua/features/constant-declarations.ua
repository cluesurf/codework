# Top-level zero-arity bindings evaluate once as immutable constants.
MaxRetries ← 3

TotalAttempts ← |1.1 + MaxRetries

Attempts ← TotalAttempts 2
⍤ "expected 5 total attempts" =5 Attempts
&p Attempts
