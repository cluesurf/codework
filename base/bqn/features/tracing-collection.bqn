# Reachable object chains survive while unreachable orphan cycles are collected
MakeNode ← {
  value ⇐ 𝕨
  next  ← 𝕩
  SetNext ⇐ { next ↩ 𝕩 }
  GetNext ⇐ { 𝕤 ⋄ next }
}

tail   ← "tail" MakeNode @
middle ← "middle" MakeNode tail
head   ← "head" MakeNode middle

# Allocate an orphan cycle inside a nested scope with no external references
{
  orphanA ← "a" MakeNode @
  orphanB ← "b" MakeNode orphanA
  orphanA.SetNext orphanB
  @
}

((head.GetNext @).GetNext @).value   # "tail"
