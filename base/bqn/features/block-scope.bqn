# Nested blocks confine inner bindings without altering outer scope
BlockScopeDemo ← { 𝕤
  total ← 10
  innerTotal ← {
    total ← 25
    total
  }
  ⟨innerTotal, total⟩
}

BlockScopeDemo @   # ⟨25, 10⟩
