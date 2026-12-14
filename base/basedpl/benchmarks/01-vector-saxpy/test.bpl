•import "code.bpl"

args ← •args
count ← { 0ₓ < ≢ ⍵ : •parse_int (0 ⌷ ⍵) ◇ 65536ₓ } args
alpha ← 2.5

indices ← ι count
input_x ← ((97ₓ | indices) - 48ₓ) × 0.25
input_y ← ((53ₓ | indices) - 26ₓ) × 0.5

actual ← VectorSaxpy [alpha input_x input_y]
expected ← (alpha × input_x) + input_y
maximum_error ← ⌈/ | (actual - expected)

•out "PASS count=" , (•fmt_int count) , " maximum_error=" , (•fmt_fixed [maximum_error 6ₓ])
