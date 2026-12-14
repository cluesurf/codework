•import "code.bpl"

args ← •args
input_path ← 0 ⌷ args
output_path ← 1 ⌷ args
out_w ← •parse_int (2 ⌷ args)
out_h ← •parse_int (3 ⌷ args)

raw ← •file.read_bytes input_path
result ← ProcessImage [raw out_w out_h]
•file.write_bytes [output_path (0 ⌷ result)]

•out "dimensions " , (•fmt_int out_w) , "x" , (•fmt_int out_h) , " min " , (•fmt_int (1 ⌷ result)) , " max " , (•fmt_int (2 ⌷ result)) , " mean " , (FormatFixed4 (3 ⌷ result)) , " sum " , (•fmt_int (4 ⌷ result))
