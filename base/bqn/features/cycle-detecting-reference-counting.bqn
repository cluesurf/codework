# Mutable namespaces can form reference cycles reclaimed once unreachable
MakeNode ← {
  label ⇐ 𝕩
  next  ← @
  SetNext ⇐ { next ↩ 𝕩 }
  GetNext ⇐ { 𝕤 ⋄ next }
}

# Build a mutually referencing cycle inside an isolated block scope
cycleLinked ← {
  a ← MakeNode "a"
  b ← MakeNode "b"
  a.SetNext b
  b.SetNext a
  ok ← (a.GetNext @).label ≡ "b"
  a ↩ @
  b ↩ @
  ok   # a and b are now unreachable and eligible for CBQN cycle collection
}

cycleLinked   # 1
