# Un (°) automatically inverts compositions of invertible primitives without writing FtoC.
CtoF ← |1.1 +32 ×1.8

BoilingC ← °CtoF 212
FreezingC ← °CtoF 32

⍤ "212 F should invert to 100 C" <1e-9 ⌵ -100 BoilingC
⍤ "32 F should invert to 0 C" <1e-9 ⌵ FreezingC
&p [BoilingC FreezingC]
