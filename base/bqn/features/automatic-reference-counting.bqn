# Track deterministic reference-counted lifetime drop when last owner clears
log ← ⟨⟩

MakeTrackedBuffer ← {
  label ← 𝕩
  refs  ← 1
  Acquire ⇐ { 𝕤 ⋄ refs +↩ 1 }
  Release ⇐ { 𝕤
    refs -↩ 1
    { refs = 0 ? log ↩ log ∾ ⟨"deinit:" ∾ label⟩ ; @ }
  }
}

first  ← MakeTrackedBuffer "alpha"
second ← first
first.Acquire @
first.Release @
afterFirst  ← log   # ⟨⟩ (second still holds a reference)
second.Release @
afterSecond ← log   # ⟨"deinit:alpha"⟩
⟨afterFirst, afterSecond⟩
