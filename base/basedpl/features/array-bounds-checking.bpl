⍝ Indexing checks array bounds and raises an error on out-of-range indices
nums ← [10ₓ 20ₓ 30ₓ]
read_at ← { ⍵ ⌷ ⍺ }

valid ← nums read_at 2ₓ
invalid ← •try { nums read_at 5ₓ } { "index_out_of_bounds" }
•print [valid invalid]  ⍝ [30 "index_out_of_bounds"]
