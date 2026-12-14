⍝ IEEE-754 binary64 is the default float mode (⎕FR = 645) in Dyalog APL.
CircleArea ← {3.141592653589793 × ⍵ × ⍵}

area ← CircleArea 2.5   ⍝ 19.634954084936208

⍝ Standard APL traps division by zero as DOMAIN ERROR (11) rather than returning Inf.
SafeDiv ← {11 :: 'Infinity' ⋄ ⍺ ÷ ⍵}
divZero ← 1 SafeDiv 0   ⍝ 'Infinity'
