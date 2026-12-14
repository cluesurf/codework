# CBQN arrays share backing storage across copies and clone lazily on update
original ← ⟨10, 20, 30⟩
copy     ← original              # shares buffer with zero allocation
copy     ↩ 99 ⌾ (0⊸⊑) copy      # copy-on-write allocates new buffer on write

⟨original, copy⟩   # ⟨⟨10, 20, 30⟩, ⟨99, 20, 30⟩⟩
