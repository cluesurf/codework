⍝ 06-expression-evaluator in BasedPL

FormatFixed6 ← {
  clean ← { (| ⍵) < 1E¯12 : 0.0 ◇ ⍵ } ⍵
  neg ← clean < 0.0
  scaled ← ⌊ 0.5 + 1000000.0 × | clean
  whole ← ⌊ scaled ÷ 1000000ₓ
  frac ← 1000000ₓ | scaled
  fraw ← •fmt_int frac
  fpad ← ((0ₓ ⌈ 6ₓ - ≢ fraw) ρ "0") , fraw
  sign ← { neg ∧ (scaled > 0ₓ) : "-" ◇ "" } 0ₓ
  sign , (•fmt_int whole) , "." , fpad
}

IsDigits ← {
  0ₓ = ≢ ⍵ : 0ₓ
  codes ← •str.bytes ⍵
  ∧/ (codes ≥ 48ₓ) ∧ (codes ≤ 57ₓ)
}

IsValidIdent ← {
  0ₓ = ≢ ⍵ : 0ₓ
  codes ← •str.bytes ⍵
  c0 ← 0 ⌷ codes
  head_ok ← ((c0 ≥ 65ₓ) ∧ (c0 ≤ 90ₓ)) ∨ ((c0 ≥ 97ₓ) ∧ (c0 ≤ 122ₓ)) ∨ (c0 = 95ₓ)
  ~ head_ok : 0ₓ
  rest ← 1 ↓ codes
  0ₓ = ≢ rest : 1ₓ
  ∧/ ((rest ≥ 65ₓ) ∧ (rest ≤ 90ₓ)) ∨ ((rest ≥ 97ₓ) ∧ (rest ≤ 122ₓ)) ∨ ((rest ≥ 48ₓ) ∧ (rest ≤ 57ₓ)) ∨ (rest = 95ₓ)
}

IsValidNumber ← {
  0ₓ = ≢ ⍵ : 0ₓ
  body ← { "-" ≡ (1 ↑ ⍵) : 1 ↓ ⍵ ◇ ⍵ } ⍵
  0ₓ = ≢ body : 0ₓ
  dots ← ⍸ "." = body
  0ₓ = ≢ dots : IsDigits body
  1ₓ ≠ ≢ dots : 0ₓ
  d ← 0 ⌷ dots
  (IsDigits (d ↑ body)) ∧ (IsDigits ((d + 1ₓ) ↓ body))
}

Tokenize ← {
  spaced ← ,/ { (⍵ = "(") ∨ (⍵ = ")") : " " , ⍵ , " " ◇ ⍵ }¨ ⍵
  •str.split_whitespace spaced
}

IsFinite ← {
  •math.is_finite ⍵
}

EvalStep ← {
  tokens ← 0 ⌷ ⍵
  pos ← 1 ⌷ ⍵
  names ← 2 ⌷ ⍵
  vals ← 3 ⌷ ⍵
  pos ≥ ≢ tokens : [0.0 pos "syntax_error"]
  tok ← pos ⌷ tokens
  pos ↩ pos + 1ₓ
  tok ≡ ")" : [0.0 pos "syntax_error"]
  ~ (tok ≡ "(") : {
    IsValidNumber tok : {
      v ← •parse_float tok
      ~ IsFinite v : [0.0 pos "division_by_zero"]
      [v pos ""]
    } 0ₓ
    IsValidIdent tok : {
      matches ← ⍸ names ≡¨ ⊂ tok
      0ₓ = ≢ matches : [0.0 pos "unbound_variable"]
      [((¯1 + ≢ matches) ⌷ matches) ⌷ vals pos ""]
    } 0ₓ
    [0.0 pos "syntax_error"]
  } 0ₓ

  (pos ≥ ≢ tokens) ∨ ((pos ⌷ tokens) ≡ ")") : [0.0 pos "syntax_error"]
  head ← pos ⌷ tokens
  pos ↩ pos + 1ₓ

  head ≡ "let" : {
    (pos ≥ ≢ tokens) ∨ (~ IsValidIdent (pos ⌷ tokens)) : [0.0 pos "syntax_error"]
    ident ← pos ⌷ tokens
    r1 ← EvalStep [tokens (pos + 1ₓ) names vals]
    0ₓ < ≢ (2 ⌷ r1) : r1
    r2 ← EvalStep [tokens (1 ⌷ r1) (names , [ident]) (vals , [0 ⌷ r1])]
    0ₓ < ≢ (2 ⌷ r2) : r2
    end_pos ← 1 ⌷ r2
    (end_pos ≥ ≢ tokens) ∨ (~ ((end_pos ⌷ tokens) ≡ ")")) : [0.0 end_pos "syntax_error"]
    ~ IsFinite (0 ⌷ r2) : [0.0 (end_pos + 1ₓ) "division_by_zero"]
    [(0 ⌷ r2) (end_pos + 1ₓ) ""]
  } 0ₓ

  head ≡ "call" : {
    (pos ≥ ≢ tokens) ∨ (~ IsValidIdent (pos ⌷ tokens)) : [0.0 pos "syntax_error"]
    fn_name ← pos ⌷ tokens
    pos ↩ pos + 1ₓ
    args ← []
    err ← ""
    {
      (0ₓ < ≢ err) ∨ (pos ≥ ≢ tokens) ∨ ((pos ⌷ tokens) ≡ ")") : 0ₓ
      step ← EvalStep [tokens pos names vals]
      0ₓ < ≢ (2 ⌷ step) : { err ↩ 2 ⌷ step } 0ₓ
      args ↩ args , [0 ⌷ step]
      pos ↩ 1 ⌷ step
      ∇ 0ₓ
    } 0ₓ
    0ₓ < ≢ err : [0.0 pos err]
    (pos ≥ ≢ tokens) ∨ (~ ((pos ⌷ tokens) ≡ ")")) : [0.0 pos "syntax_error"]
    pos ↩ pos + 1ₓ
    fn_name ≡ "abs" : { (1ₓ ≠ ≢ args) : [0.0 pos "arity_mismatch"] ◇ [(| 0 ⌷ args) pos ""] } 0ₓ
    fn_name ≡ "min" : { (2ₓ ≠ ≢ args) : [0.0 pos "arity_mismatch"] ◇ [((0 ⌷ args) ⌊ (1 ⌷ args)) pos ""] } 0ₓ
    fn_name ≡ "max" : { (2ₓ ≠ ≢ args) : [0.0 pos "arity_mismatch"] ◇ [((0 ⌷ args) ⌈ (1 ⌷ args)) pos ""] } 0ₓ
    fn_name ≡ "pow" : {
      2ₓ ≠ ≢ args : [0.0 pos "arity_mismatch"]
      v ← (0 ⌷ args) * (1 ⌷ args)
      ~ IsFinite v : [0.0 pos "division_by_zero"]
      [v pos ""]
    } 0ₓ
    fn_name ≡ "clamp" : {
      3ₓ ≠ ≢ args : [0.0 pos "arity_mismatch"]
      [(((0 ⌷ args) ⌈ (1 ⌷ args)) ⌊ (2 ⌷ args)) pos ""]
    } 0ₓ
    [0.0 pos "unknown_function"]
  } 0ₓ

  ~ (head ∈ ["neg" "+" "-" "*" "/"]) : [0.0 pos "syntax_error"]
  ops ← []
  err ← ""
  {
    (0ₓ < ≢ err) ∨ (pos ≥ ≢ tokens) ∨ ((pos ⌷ tokens) ≡ ")") : 0ₓ
    step ← EvalStep [tokens pos names vals]
    0ₓ < ≢ (2 ⌷ step) : { err ↩ 2 ⌷ step } 0ₓ
    ops ↩ ops , [0 ⌷ step]
    pos ↩ 1 ⌷ step
    ∇ 0ₓ
  } 0ₓ
  0ₓ < ≢ err : [0.0 pos err]
  (pos ≥ ≢ tokens) ∨ (~ ((pos ⌷ tokens) ≡ ")")) : [0.0 pos "syntax_error"]
  pos ↩ pos + 1ₓ

  head ≡ "neg" : {
    1ₓ ≠ ≢ ops : [0.0 pos "arity_mismatch"]
    [(- (0 ⌷ ops)) pos ""]
  } 0ₓ
  2ₓ ≠ ≢ ops : [0.0 pos "arity_mismatch"]
  a ← 0 ⌷ ops
  b ← 1 ⌷ ops
  head ≡ "+" : { v ← a + b ◇ ~ IsFinite v : [0.0 pos "division_by_zero"] ◇ [v pos ""] } 0ₓ
  head ≡ "-" : { v ← a - b ◇ ~ IsFinite v : [0.0 pos "division_by_zero"] ◇ [v pos ""] } 0ₓ
  head ≡ "*" : { v ← a × b ◇ ~ IsFinite v : [0.0 pos "division_by_zero"] ◇ [v pos ""] } 0ₓ
  b = 0.0 : [0.0 pos "division_by_zero"]
  v ← a ÷ b
  ~ IsFinite v : [0.0 pos "division_by_zero"]
  [v pos ""]
}

EvaluateLine ← {
  tokens ← Tokenize ⍵
  0ₓ = ≢ tokens : "error syntax_error"
  step ← EvalStep [tokens 0ₓ [] []]
  0ₓ < ≢ (2 ⌷ step) : "error " , (2 ⌷ step)
  (1 ⌷ step) ≠ ≢ tokens : "error syntax_error"
  "ok " , (FormatFixed6 (0 ⌷ step))
}
