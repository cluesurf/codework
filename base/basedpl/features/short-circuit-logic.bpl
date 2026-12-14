⍝ Guard branches short-circuit so division by zero and side effects never run
probe_count ← 0ₓ
probe_side_effect ← { probe_count ↩ probe_count + 1ₓ ◇ 1ₓ }

safe_divides ← {
  ⍺ = 0ₓ : 0ₓ
  0ₓ = ⍺ | ⍵
}

div_res ← 0ₓ safe_divides 10ₓ
or_res ← { 1ₓ : 1ₓ ◇ probe_side_effect 0ₓ } 0ₓ
•print [div_res or_res probe_count]  ⍝ [0 1 0]
