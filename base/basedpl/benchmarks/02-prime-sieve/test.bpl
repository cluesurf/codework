•import "code.bpl"

args ← •args
limit ← { 0ₓ < ≢ ⍵ : •parse_int (0 ⌷ ⍵) ◇ 1000000ₓ } args
result ← SievePrimes limit
•out (•fmt_int (0 ⌷ result)) , " " , (•fmt_int (1 ⌷ result)) , " " , (•fmt_int (2 ⌷ result))
