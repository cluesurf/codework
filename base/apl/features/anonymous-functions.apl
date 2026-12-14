⍝ Operators bind captured parameters into anonymous derived functions.
MakeAdder ← {⍺⍺ + ⍵}

addFive ← 5 MakeAdder
addTen ← 10 MakeAdder

r1 ← addFive 7   ⍝ 12
r2 ← addTen 3    ⍝ 13
