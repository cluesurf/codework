# Test element membership using the built-in Member Of primitive (∊)
allowed ← ⟨"admin", "editor", "viewer"⟩

IsAllowedRole ← {
  ⊑ (<𝕩) ∊ allowed
}

⟨IsAllowedRole "editor", IsAllowedRole "guest"⟩   # ⟨1, 0⟩
