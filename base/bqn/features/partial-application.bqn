# Bind the left argument of a dyadic function using Before (⊸)
FormatTag ← { 𝕨 ∾ 𝕩 }
InfoLog   ← "[info] " ⊸ FormatTag

InfoLog "ready"   # "[info] ready"
