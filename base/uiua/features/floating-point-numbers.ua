# IEEE-754 f64 arithmetic supports π, Infinity (∞), and NaN (where NaN ≠ NaN).
CircleArea ← |1.1 × π × . .
IsNaN ← |1.1 ≠ . .

Area ← CircleArea 2.5
PosInf ← ÷ 0 1
NotNum ← ÷ 0 0

⍤ "expected ~19.634954" <1e-9 ⌵ -19.634954084936208 Area
⍤ "1 / 0 should be ∞" =∞ PosInf
⍤ "0 / 0 should be NaN" IsNaN NotNum
&p [Area PosInf (IsNaN NotNum)]
