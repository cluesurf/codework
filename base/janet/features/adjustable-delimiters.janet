# Janet long strings open and close with any matching run of backticks,
# preserving quotes, apostrophes, and hash marks without escapes.
(def quoted ``she said "it's #ok#"``)

(print quoted)          # she said "it's #ok#"
(print (length quoted)) # 20
