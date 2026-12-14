# Filter elements aligned with a boolean mask using Replicate (/)
values ← ⟨10, 20, 30, 40, 50⟩
kept   ← ⟨1, 0, 1, 0, 1⟩ / values   # ⟨10, 30, 50⟩
empty  ← ⟨0, 0, 0⟩ / ⟨1, 2, 3⟩      # ⟨⟩
⟨kept, empty⟩
