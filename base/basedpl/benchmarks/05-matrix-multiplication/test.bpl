•import "code.bpl"

args ← •args
text ← •file.read_text (0 ⌷ args)
tokens ← •str.split_whitespace text
size ← •parse_int (0 ⌷ tokens)
cells ← size × size

matrix_a ← •parse_float¨ (1ₓ + ι cells) ⌷ tokens
matrix_b ← •parse_float¨ (1ₓ + cells + ι cells) ⌷ tokens
summary ← MultiplyMatrices [size matrix_a matrix_b]

•out "size " , (•fmt_int (0 ⌷ summary))
•out "trace " , (FormatFixed6 (1 ⌷ summary))
•out "sum " , (FormatFixed6 (2 ⌷ summary))
•out "corners " , (FormatFixed6 (3 ⌷ summary)) , " " , (FormatFixed6 (4 ⌷ summary)) , " " , (FormatFixed6 (5 ⌷ summary))
