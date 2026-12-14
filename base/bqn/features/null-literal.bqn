# The null character @ serves as BQN's dedicated absent sentinel value
nickname ← @

DisplayName ← {
  𝕩 ≡ @ ? "guest" ;
  𝕩
}

fallback ← DisplayName nickname   # "guest"
present  ← DisplayName "Ada"      # "Ada"
emptyOk  ← DisplayName ""         # "" (distinct from @)
⟨fallback, present, emptyOk⟩
