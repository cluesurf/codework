⍝ Left arrow (←) initializes and updates mutable variable bindings.
ScoreDemo ← {
  score ← 10
  score ← score + 15
  score ← 40
  score
}

finalScore ← ScoreDemo 0   ⍝ 40
