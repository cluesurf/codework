# Inline conditional expression binds Tier directly via switch (⨬) with no mutable variable.
Classify ← |1.1 ⨬("cold"|"mild"|"hot") + ⊃(≥15|≥30)

Tier ← Classify 32
Mild ← Classify 20
Cold ← Classify 5

⍤ "32 should be hot" ≍ "hot" Tier
⍤ "20 should be mild" ≍ "mild" Mild
⍤ "5 should be cold" ≍ "cold" Cold
&p {Tier Mild Cold}
