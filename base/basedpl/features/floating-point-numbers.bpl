⍝ IEEE-754 binary64 arithmetic including Infinity and NaN
circle_area ← { 3.141592653589793 × ⍵ × ⍵ }

area ← circle_area 2.5
pos_inf ← 1.0 ÷ 0.0
nan_val ← 0.0 ÷ 0.0

•print [area pos_inf (nan_val ≠ nan_val)]  ⍝ [19.634954084936208 ∞ 1]
