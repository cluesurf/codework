•import "code.bpl"

args ← •args
input_path ← 0 ⌷ args
top_count ← { 1ₓ < ≢ ⍵ : •parse_int (1 ⌷ ⍵) ◇ 10ₓ } args

bytes ← •file.read_bytes input_path
summary ← bytes CountWordFrequencies top_count
entries ← 0 ⌷ summary
total_words ← 1 ⌷ summary
unique_words ← 2 ⌷ summary

{ •out (0 ⌷ ⍵) , " " , (•fmt_int (1 ⌷ ⍵)) }¨ entries
•out "total " , (•fmt_int total_words) , " unique " , (•fmt_int unique_words)
