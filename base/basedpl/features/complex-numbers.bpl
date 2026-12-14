⍝ Complex literals use J to separate real and imaginary components
first ← 3J4
second ← 1J¯2

sum_c ← first + second
prod_c ← first × second
mag_c ← | first
•print [sum_c prod_c mag_c]  ⍝ [4J2 11J¯2 5.0]
