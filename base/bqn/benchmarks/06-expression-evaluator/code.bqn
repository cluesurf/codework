FmtInt ← {
  𝕩 = 0 ? "0" ;
  digits ← ""
  n ← 𝕩
  {
    n > 0 ?
    digits ↩ ('0' + 10 | n) ∾ digits
    n ↩ ⌊ n ÷ 10
    𝕊 @
  ; @ } @
  digits
}

FormatFixed6 ← {
  clean ← { (|𝕩) < 1e¯12 ? 0 ; 𝕩 } 𝕩
  isNeg ← clean < 0
  scaled ← ⌊ 0.5 + 1000000 × |clean
  whole ← ⌊ scaled ÷ 1000000
  frac ← 1000000 | scaled
  fraw ← FmtInt frac
  fstr ← ((0 ⌈ 6 - ≠fraw) ⥊ '0') ∾ fraw
  sign ← { isNeg ∧ (scaled > 0) ? "-" ; "" }
  sign ∾ (FmtInt whole) ∾ "." ∾ fstr
}

IsIdent ← {
  0 = ≠𝕩 ? 0 ;
  codes ← 𝕩 - @
  c0 ← 0⊑codes
  ok0 ← ((c0 ≥ 65) ∧ (c0 ≤ 90)) ∨ ((c0 ≥ 97) ∧ (c0 ≤ 122)) ∨ (c0 = 95)
  ¬ok0 ? 0 ;
  rest ← 1 ↓ codes
  ∧´ ((rest ≥ 65) ∧ (rest ≤ 90)) ∨ ((rest ≥ 97) ∧ (rest ≤ 122)) ∨ ((rest ≥ 48) ∧ (rest ≤ 57)) ∨ (rest = 95)
}

IsDigits ← {
  0 = ≠𝕩 ? 0 ;
  codes ← 𝕩 - @
  ∧´ (codes ≥ 48) ∧ (codes ≤ 57)
}

IsNumber ← {
  0 = ≠𝕩 ? 0 ;
  body ← { '-' = 0⊑𝕩 ? 1 ↓ 𝕩 ; 𝕩 } 𝕩
  dots ← / body = '.'
  0 = ≠dots ? IsDigits body ;
  1 ≠ ≠dots ? 0 ;
  d ← 0⊑dots
  (IsDigits d ↑ body) ∧ (IsDigits (d + 1) ↓ body)
}

ParseNum ← {
  bqnStr ← { 𝕩 = '-' ? '¯' ; 𝕩 }¨ 𝕩
  •BQN bqnStr
}

Tokenize ← {
  line ← 𝕩
  spaced ← ∾ { (𝕩 = '(') ∨ (𝕩 = ')') ? " " ∾ ⟨𝕩⟩ ∾ " " ; ⟨𝕩⟩ }¨ line
  ws ← (spaced = ' ') ∨ (spaced = @+9) ∨ (spaced = @+10) ∨ (spaced = @+13)
  nonWs ← ¬ws
  starts ← nonWs ∧ ¬ 0 ∾ ¯1 ↓ nonWs
  groups ← (+`starts) × nonWs
  1 ↓ groups ⊔ spaced
}

IsFinite ← {
  (𝕩 = ∞) ∨ (𝕩 = ¯∞) ∨ (𝕩 ≠ 𝕩) ? 0 ; 1
}

EvalStep ← {
  ⟨toks, pos, names, vals⟩ ← 𝕩
  pos ≥ ≠toks ? ⟨0, pos, "syntax_error"⟩ ;
  tok ← pos⊑toks
  pos ↩ pos + 1
  tok ≡ ")" ? ⟨0, pos, "syntax_error"⟩ ;
  ¬(tok ≡ "(") ? {
    IsNumber tok ? ⟨ParseNum tok, pos, ""⟩ ;
    IsIdent tok ? {
      k ← (≠names) - 1
      found ← 0
      out ← 0
      {
        (k < 0) ∨ found ? @ ;
        { tok ≡ k⊑names ? found ↩ 1 ⋄ out ↩ k⊑vals ; @ }
        k ↩ k - 1
        𝕊 @
      } @
      found ? ⟨out, pos, ""⟩ ; ⟨0, pos, "unbound_variable"⟩
    } ;
    ⟨0, pos, "syntax_error"⟩
  } ;

  pos ≥ ≠toks ? ⟨0, pos, "syntax_error"⟩ ;
  (pos⊑toks) ≡ ")" ? ⟨0, pos, "syntax_error"⟩ ;
  head ← pos⊑toks
  pos ↩ pos + 1

  head ≡ "let" ? {
    pos ≥ ≠toks ? ⟨0, pos, "syntax_error"⟩ ;
    ident ← pos⊑toks
    pos ↩ pos + 1
    ¬IsIdent ident ? ⟨0, pos, "syntax_error"⟩ ;
    r1 ← EvalStep ⟨toks, pos, names, vals⟩
    0 < ≠2⊑r1 ? r1 ;
    r2 ← EvalStep ⟨toks, 1⊑r1, names ∾ ⟨ident⟩, vals ∾ ⟨0⊑r1⟩⟩
    0 < ≠2⊑r2 ? r2 ;
    endPos ← 1⊑r2
    endPos ≥ ≠toks ? ⟨0, endPos, "syntax_error"⟩ ;
    ¬((endPos⊑toks) ≡ ")") ? ⟨0, endPos, "syntax_error"⟩ ;
    ⟨0⊑r2, endPos + 1, ""⟩
  } ;

  head ≡ "call" ? {
    pos ≥ ≠toks ? ⟨0, pos, "syntax_error"⟩ ;
    fnName ← pos⊑toks
    pos ↩ pos + 1
    ¬IsIdent fnName ? ⟨0, pos, "syntax_error"⟩ ;
    args ← ⟨⟩
    err ← ""
    {
      0 < ≠err ? @ ;
      pos ≥ ≠toks ? @ ;
      (pos⊑toks) ≡ ")" ? @ ;
      r1 ← EvalStep ⟨toks, pos, names, vals⟩
      {
        0 < ≠2⊑r1 ? err ↩ 2⊑r1 ⋄ pos ↩ 1⊑r1 ;
        args ↩ args ∾ ⟨0⊑r1⟩ ⋄ pos ↩ 1⊑r1
      }
      𝕊 @
    } @
    0 < ≠err ? ⟨0, pos, err⟩ ;
    pos ≥ ≠toks ? ⟨0, pos, "syntax_error"⟩ ;
    ¬((pos⊑toks) ≡ ")") ? ⟨0, pos, "syntax_error"⟩ ;
    pos ↩ pos + 1
    expected ← {
      fnName ≡ "abs" ? 1 ;
      (fnName ≡ "min") ∨ (fnName ≡ "max") ∨ (fnName ≡ "pow") ? 2 ;
      fnName ≡ "clamp" ? 3 ; ¯1
    }
    expected < 0 ? ⟨0, pos, "unknown_function"⟩ ;
    (≠args) ≠ expected ? ⟨0, pos, "arity_mismatch"⟩ ;
    fnName ≡ "pow" ? {
      a ← 0⊑args
      b ← 1⊑args
      ((a = 0) ∧ (b < 0)) ∨ ((a < 0) ∧ (b ≠ ⌊b)) ? ⟨0, pos, "division_by_zero"⟩ ;
      out ← a ⋆ b
      IsFinite out ? ⟨out, pos, ""⟩ ; ⟨0, pos, "division_by_zero"⟩
    } ;
    out ← {
      fnName ≡ "abs" ? |0⊑args ;
      fnName ≡ "min" ? (0⊑args) ⌊ (1⊑args) ;
      fnName ≡ "max" ? (0⊑args) ⌈ (1⊑args) ;
      ((0⊑args) ⌈ (1⊑args)) ⌊ (2⊑args)
    }
    IsFinite out ? ⟨out, pos, ""⟩ ; ⟨0, pos, "division_by_zero"⟩
  } ;

  (head ≡ "neg") ∨ (head ≡ "+") ∨ (head ≡ "-") ∨ (head ≡ "*") ∨ (head ≡ "/") ? {
    args ← ⟨⟩
    err ← ""
    {
      0 < ≠err ? @ ;
      pos ≥ ≠toks ? @ ;
      (pos⊑toks) ≡ ")" ? @ ;
      r1 ← EvalStep ⟨toks, pos, names, vals⟩
      {
        0 < ≠2⊑r1 ? err ↩ 2⊑r1 ⋄ pos ↩ 1⊑r1 ;
        args ↩ args ∾ ⟨0⊑r1⟩ ⋄ pos ↩ 1⊑r1
      }
      𝕊 @
    } @
    0 < ≠err ? ⟨0, pos, err⟩ ;
    pos ≥ ≠toks ? ⟨0, pos, "syntax_error"⟩ ;
    ¬((pos⊑toks) ≡ ")") ? ⟨0, pos, "syntax_error"⟩ ;
    pos ↩ pos + 1
    head ≡ "neg" ? {
      1 ≠ ≠args ? ⟨0, pos, "arity_mismatch"⟩ ;
      ⟨-0⊑args, pos, ""⟩
    } ;
    2 ≠ ≠args ? ⟨0, pos, "arity_mismatch"⟩ ;
    a ← 0⊑args
    b ← 1⊑args
    (head ≡ "/") ∧ (b = 0) ? ⟨0, pos, "division_by_zero"⟩ ;
    out ← {
      head ≡ "+" ? a + b ;
      head ≡ "-" ? a - b ;
      head ≡ "*" ? a × b ;
      a ÷ b
    }
    IsFinite out ? ⟨out, pos, ""⟩ ; ⟨0, pos, "division_by_zero"⟩
  } ;

  ⟨0, pos, "syntax_error"⟩
}

TrimLine ← {
  ws ← (𝕩 = ' ') ∨ (𝕩 = @+9) ∨ (𝕩 = @+13)
  idxs ← / ¬ws
  0 = ≠idxs ? "" ;
  s ← 0⊑idxs
  e ← 1 + ¯1⊑idxs
  s ↓ e ↑ 𝕩
}

EvaluateLines ⇐ {
  raw ← 𝕩
  0 = ≠raw ? ⟨⟩ ;
  isLf ← raw = @+10
  rawLines ← (0 ∾ +`¯1 ↓ isLf) ⊔ raw
  out ← ⟨⟩
  i ← 0
  {
    i ≥ ≠rawLines ? @ ;
    line ← TrimLine { (≠𝕩) > 0 ? { (¯1⊑𝕩 = @+10) ? ¯1 ↓ 𝕩 ; 𝕩 } 𝕩 ; 𝕩 } (i⊑rawLines)
    {
      0 = ≠line ? @ ;
      '#' = 0⊑line ? @ ;
      toks ← Tokenize line
      r ← EvalStep ⟨toks, 0, ⟨⟩, ⟨⟩⟩
      entry ← {
        0 < ≠2⊑r ? "error " ∾ 2⊑r ;
        (1⊑r) ≠ ≠toks ? "error syntax_error" ;
        "ok " ∾ FormatFixed6 0⊑r
      }
      out ↩ out ∾ ⟨entry⟩
    }
    i ↩ i + 1
    𝕊 @
  } @
  out
}
