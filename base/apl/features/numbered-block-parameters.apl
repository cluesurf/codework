⍝ Dfns bind positional parameters implicitly as ⍺ (left) and ⍵ (right).
⎕IO ← 1
shifted ← {⍵ + 5}¨ 10 20 30         ⍝ 15 25 35
product ← {⍺ × ⍵}/ 2 3 4            ⍝ 24

pairs ← ('b' 2) ('a' 1) ('c' 3)
sorted ← {⍵[⍋⊃¨⍵]} pairs            ⍝ ('a' 1) ('b' 2) ('c' 3)
