# Single-quoted character literals are distinct from 1-element strings
letter ← 'A'
omega  ← 'Ω'

# Subtracting the null character @ yields the Unicode scalar code point
CodePoint ← { 𝕩 - @ }

codeA     ← CodePoint letter      # 65
codeOmega ← CodePoint omega       # 937
isChar    ← (•Type letter) ≠ (•Type "A")   # 1 (character type 2 vs array type 0)
⟨codeA, codeOmega, isChar⟩
