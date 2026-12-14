•import "code.bpl"

args ← •args
count ← { 0ₓ < ≢ ⍵ : •parse_int (0 ⌷ ⍵) ◇ 65536ₓ } args
block_size ← 256ₓ

indices ← ι count
values ← ((101ₓ | indices) - 50ₓ) × 0.125

actual ← block_size BlockReduceSum values
expected ← +/ values
error ← | (actual - expected)

•out "PASS count=" , (•fmt_int count) , " sum=" , (•fmt_fixed [actual 6ₓ]) , " error=" , (•fmt_fixed [error 6ₓ])
