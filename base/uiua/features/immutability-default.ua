# Bindings are immutable values; updates thread fresh values rather than mutating in place.
Base ← 10
Next ← +5 Base

# Iterative state updates pass the new count across steps with repeat (⍥).
Count ← ⍥(+1) 2 0

⍤ "Base stays 10" =10 Base
⍤ "Next equals 15" =15 Next
⍤ "Count equals 2" =2 Count
&p [Base Next Count]
