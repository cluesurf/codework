⍝ Raise an error with •throw and recover in the caller via •try
parse_positive ← {
  n ← •parse_int ⍵
  n ≤ 0ₓ : •throw "non_positive"
  n
}

safe_parse ← { •try { parse_positive ⍵ } { 0ₓ } }
•print [(safe_parse "-4") (safe_parse "12")]  ⍝ [0 12]
