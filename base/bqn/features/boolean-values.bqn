# BQN encodes booleans as numeric 1 (true) and 0 (false) with ¬, ∧, and ∨
isReady  ← 1
hasError ← 0

canProceed ← isReady ∧ ¬hasError       # 1 (true)
isBlocked  ← (¬isReady) ∨ hasError     # 0 (false)
cmpFalse   ← hasError ∨ (3 > 5)        # 0 (false)
isNumeric  ← 1 = •Type isReady         # 1 (BQN booleans are numbers, not a distinct type)
⟨canProceed, isBlocked, cmpFalse, isNumeric⟩
