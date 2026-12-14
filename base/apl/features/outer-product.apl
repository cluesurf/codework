⍝ Outer product (∘.f) applies f to every cross pair of elements.
left ← 1 2 3
right ← 10 20 30

mulTable ← left ∘.× right   ⍝ 3 3 ⍴ 10 20 30 20 40 60 30 60 90
addTable ← 1 2 ∘.+ 10 20    ⍝ 2 2 ⍴ 11 21 12 22
