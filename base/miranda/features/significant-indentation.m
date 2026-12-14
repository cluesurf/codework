|| Offside-rule indentation delimits guarded clauses with no braces or end
classify_sign :: num -> [char]
classify_sign n
  = "positive", if n > 0
  = "zero",     if n = 0
  = "negative", otherwise

signs :: [[char]]
signs = map classify_sign [5, 0, -3]
