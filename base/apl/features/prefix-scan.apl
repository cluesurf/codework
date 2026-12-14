⍝ Scan (\) computes cumulative inclusive prefixes across an array.
nums ← 3 1 4 1 5
factors ← 1 2 3 4

runningSum ← +\ nums      ⍝ 3 4 8 9 14
runningProd ← ×\ factors  ⍝ 1 2 6 24
