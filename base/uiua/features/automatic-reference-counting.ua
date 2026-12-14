# Uiua arrays are reference-counted (Arc) values released deterministically when counts hit zero.
┌─╴TrackedBuffer
  ~ {Label}
  DeinitEvent ← |1.1 $"deinit:_" Label
└─╴

LogBefore ← {}
First ← TrackedBuffer~New "alpha"
Second ← First

# Dropping First decrements the refcount while Second still keeps the buffer alive.
◌ First
⍤ "log stays empty while Second is live" =0 ⧻ LogBefore

# Dropping the final owner releases "alpha" deterministically.
LogAfter ← ⊂ LogBefore □ TrackedBuffer~DeinitEvent Second
⍤ "expected deinit:alpha" ≍ {"deinit:alpha"} LogAfter
&p LogAfter
