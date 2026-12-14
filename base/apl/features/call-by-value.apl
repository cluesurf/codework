⍝ Functions receive array values by value, leaving caller bindings untouched.
AddTenLocally ← {
  amount ← ⍵
  amount ← amount + 10
  amount
}

price ← 50
returned ← AddTenLocally price   ⍝ returned is 60, price remains 50
zeroOut ← AddTenLocally 0        ⍝ 10
