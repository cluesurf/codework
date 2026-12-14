# Double an integer input by multiplying it by 2
DoubleValue ← {
  2 × 𝕩  # multiply argument by 2 and return the product
}

pos ← DoubleValue 6    # 12
neg ← DoubleValue ¯3   # ¯6
⟨pos, neg⟩
