⍝ Nested dfn scopes shadow value cleanly across type transitions.
ShadowDemo ← {
  value ← '42'
  {
    value ← ⍎ ⍵
    {
      value ← ⍵ × 2
      value
    } value
  } value
}

finalValue ← ShadowDemo 0   ⍝ 84
