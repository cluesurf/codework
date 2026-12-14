# Namespace destructuring imports only the named symbols into scope
stats ← {
  Min ⇐ ⌊
  Max ⇐ ⌈
  Abs ⇐ |
}

# Import Min and Max only; Abs stays outside the current lexical scope
⟨Min, Max⟩ ← stats

low  ← 3 Min 7   # 3
high ← 3 Max 7   # 7
⟨low, high⟩
