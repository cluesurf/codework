# Conditional blocks evaluate directly to a value with no mutable temp
Parity ← {
  n ← 𝕩
  label ← {
    0 = 2 | n ? "even" ;
    "odd"
  }
  label
}

first  ← Parity 4   # "even"
second ← Parity 7   # "odd"
⟨first, second⟩
