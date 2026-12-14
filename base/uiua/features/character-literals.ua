# Single-character literals use @ and subtract @\0 to obtain Unicode scalar values.
Letter ← @A
Omega ← @Ω

CodePoint ← |1.1 -@\0

LetterCode ← CodePoint Letter
OmegaCode ← CodePoint Omega
⍤ "A should be 65" =65 LetterCode
⍤ "Ω should be 937" =937 OmegaCode
&p [LetterCode OmegaCode]
