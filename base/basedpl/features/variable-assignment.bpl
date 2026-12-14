⍝ Define with ← and mutate an existing binding with ↩
run_score ← {
  score ← 10ₓ
  score ↩ score + 15ₓ
  score ↩ 40ₓ
  score
}

•print run_score 0ₓ  ⍝ 40
