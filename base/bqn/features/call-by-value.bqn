# Updating a local copy inside a function leaves the caller's binding intact
AddTenLocally ← {
  amount ← 𝕩
  amount ↩ amount + 10
  amount
}

price  ← 50
result ← AddTenLocally price   # 60 while price stays 50
⟨result, price⟩                # ⟨60, 50⟩
