•import "code.bpl"

args ← •args
dimension ← { 0ₓ < ≢ ⍵ : •parse_int (0 ⌷ ⍵) ◇ 64ₓ } args
tile ← 16ₓ

cells ← dimension × dimension
indices ← ι cells
matrix_a ← [dimension dimension] ρ (((37ₓ | indices) - 18ₓ) × 0.25)
matrix_b ← [dimension dimension] ρ (((29ₓ | indices) - 14ₓ) × 0.5)

actual ← TiledMatrixMultiply [tile matrix_a matrix_b]
expected ← matrix_a +.× matrix_b
maximum_error ← ⌈/ | , (actual - expected)

•out "PASS dimension=" , (•fmt_int dimension) , " maximum_error=" , (•fmt_fixed [maximum_error 6ₓ])
