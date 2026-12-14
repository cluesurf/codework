# Built-in map, insert, and get provide immutable string-keyed associative arrays.
Scores ← map {"ada" "lin" "sam"} [95 88 91]
Updated ← insert "lin" 92 Scores

LookupUpdatedScore ← |1.1 get ∶ Updated

LinScore ← LookupUpdatedScore "lin"
AdaScore ← LookupUpdatedScore "ada"

⍤ "lin should be updated to 92" =92 LinScore
⍤ "ada should remain 95" =95 AdaScore
&p [LinScore AdaScore]
