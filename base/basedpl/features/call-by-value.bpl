⍝ Modifying the parameter binding inside a dfn leaves the caller untouched
add_ten_locally ← {
  amount ← ⍵
  amount ↩ amount + 10ₓ
  amount
}

price ← 50ₓ
updated ← add_ten_locally price
•print [updated price]  ⍝ [60 50]
