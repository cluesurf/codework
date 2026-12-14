# Transform a projected slice and invert the projection with Under (⌾)
incHead   ← (1⊸+)⌾(2⊸↑) ⟨10, 20, 30, 40⟩      # ⟨11, 21, 30, 40⟩
doubleIdx ← (2⊸×)⌾(0‿2⊸⊏) ⟨1, 2, 3, 4⟩        # ⟨2, 2, 6, 4⟩
⟨incHead, doubleIdx⟩
