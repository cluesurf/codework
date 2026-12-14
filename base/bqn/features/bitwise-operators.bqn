# Fixed-width bitwise operations via BQN's standard •bit system namespace
maskA ← ⟨12⟩   # 0b1100
maskB ← ⟨10⟩   # 0b1010

bitAnd ← ⊑ maskA 8•bit._and maskB                    # 8  (0b1000)
bitOr  ← ⊑ maskA 8•bit._or  maskB                    # 14 (0b1110)
bitXor ← ⊑ maskA 8•bit._xor maskB                    # 6  (0b0110)
bitNot ← ⊑ ⟨15⟩ 8•bit._and (8•bit._not maskA)        # 3  (0b0011)
⟨bitAnd, bitOr, bitXor, bitNot⟩
