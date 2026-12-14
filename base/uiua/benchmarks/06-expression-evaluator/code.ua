FormatFixed6 ← (
  v ← .
  clean ← ⨬(v|0) < 1e-12 ⌵ v
  isNeg ← <0 clean
  scaled ← ⌊ +0.5 × 1000000 ⌵ clean
  whole ← ⌊ ÷ 1000000 scaled
  frac ← ◿ 1000000 scaled
  fraw ← °⋕ frac
  pad ← ▽ (↥0 - ⧻ fraw 6) @0
  fstr ← ⊂ pad fraw
  sign ← ⨬(""|"-" ) × isNeg >0 scaled
  $"__._" sign whole fstr
)

IsIdent ← (
  tok ← .
  ⨬(
    codes ← - @\0 tok
    c0 ← ⊢ codes
    ok0 ← ↥ (× (≥65 c0) (≤90 c0)) ↥ (× (≥97 c0) (≤122 c0)) (=95 c0)
    rest ← ↘1 codes
    okRest ← /× ↥ (× (≥65 rest) (≤90 rest)) ↥ (× (≥97 rest) (≤122 rest)) ↥ (× (≥48 rest) (≤57 rest)) (=95 rest)
    × ok0 okRest
  | 0
  ) =0 ⧻ tok
)

IsDigits ← (
  s ← .
  ⨬(
    codes ← - @\0 s
    /× × (≥48 codes) (≤57 codes)
  | 0
  ) =0 ⧻ s
)

IsNumber ← (
  tok ← .
  ⨬(
    body ← ⨬(tok|↘1 tok) = @- ⊢ tok
    dots ← ⊚ (= @. body)
    ⨬(
      ⨬(
        0
      | d ← ⊢ dots
        × (IsDigits ↙ d body) (IsDigits ↘ (+1 d) body)
      ) =1 ⧻ dots
    | IsDigits body
    ) =0 ⧻ dots
  | 0
  ) =0 ⧻ tok
)

Tokenize ← (
  line ← .
  spaced ← ⊜(
    c ← ⊢ .
    ⨬(
      .
    | $" _ " c
    ) ↥ (= @( c) (= @) c)
  ) ⇡ ⧻ line line
  flat ← /⊂ spaced
  ws ← ↥ (= @\s flat) ↥ (= @\t flat) ↥ (= @\r flat) (= @\n flat)
  ⊜□ ¬ ws flat
)

# Evaluates (toks, pos, envMap) -> [box val, box nextPos, box err]
EvalStep ← |1 (
  state ← .
  toks ← ⊔ ⊡0 state
  pos ← ⊔ ⊡1 state
  env ← ⊔ ⊡2 state
  ⨬(
    tok ← ⊔ ⊡ pos toks
    pos ← +1 pos
    ⨬(
      ⨬(
        ⨬(
          ⨬(
            [□ 0 □ pos □ "syntax_error"]
          | ⨬(
              [□ 0 □ pos □ "unbound_variable"]
            | [□ (get tok env) □ pos □ ""]
            ) has tok env
          ) IsIdent tok
        | [□ (⋕ tok) □ pos □ ""]
        ) IsNumber tok
      | # List expression starting after "("
        ⨬(
          head ← ⊔ ⊡ pos toks
          pos ← +1 pos
          ⨬(
            ⨬(
              ⨬(
                [□ 0 □ pos □ "syntax_error"]
              | # Unary neg or binary + - * /
                args ← []
                err ← ""
                pos args err
                ⍢(
                  # Parse argument while pos < len and toks[pos] != ")" and err == ""
                  r ← EvalStep [□ toks □ . □ env]
                  nextErr ← ⊔ ⊡2 r
                  nextPos ← ⊔ ⊡1 r
                  nextVal ← ⊔ ⊡0 r
                  ⨬(
                    nextPos (⊂ ∶ nextVal) ""
                  | nextPos ∶ nextErr
                  ) >0 ⧻ nextErr
                | × (=0 ⧻ ⊙⊙.) × (< ⧻ toks .) ¬ ≍ □")" ⊡ . toks
                )
                err ← ⊙⊙.
                args ← ⊙.
                pos ← .
                ⨬(
                  ⨬(
                    pos ← +1 pos
                    ⨬(
                      ⨬(
                        [□ 0 □ pos □ "arity_mismatch"]
                      | a ← ⊡0 args
                        b ← ⊡1 args
                        ⨬(
                          out ← ⨬(⨬(⨬(÷ b a|× a b) ≍ "*" head|- b a) ≍ "-" head|+ a b) ≍ "+" head
                          ⨬(
                            [□ out □ pos □ ""]
                          | [□ 0 □ pos □ "division_by_zero"]
                          ) ↥ (= ∞ ⌵ out) (≠ out out)
                        | [□ 0 □ pos □ "division_by_zero"]
                        ) × (=0 b) (≍ "/" head)
                      ) =2 ⧻ args
                    | ⨬(
                        [□ 0 □ pos □ "arity_mismatch"]
                      | [□ (¯ ⊢ args) □ pos □ ""]
                      ) =1 ⧻ args
                    ) ≍ "neg" head
                  | [□ 0 □ pos □ "syntax_error"]
                  ) ↥ (≥ ⧻ toks pos) (¬ ≍ □")" ⊡ pos toks)
                | [□ 0 □ pos □ err]
                ) >0 ⧻ err
              ) ↥ (≍ "neg" head) ↥ (≍ "+" head) ↥ (≍ "-" head) ↥ (≍ "*" head) (≍ "/" head)
            | # Builtin call: (call fn args...)
              ⨬(
                fnName ← ⊔ ⊡ pos toks
                pos ← +1 pos
                ⨬(
                  [□ 0 □ pos □ "syntax_error"]
                | args ← []
                  err ← ""
                  pos args err
                  ⍢(
                    r ← EvalStep [□ toks □ . □ env]
                    nextErr ← ⊔ ⊡2 r
                    nextPos ← ⊔ ⊡1 r
                    nextVal ← ⊔ ⊡0 r
                    ⨬(
                      nextPos (⊂ ∶ nextVal) ""
                    | nextPos ∶ nextErr
                    ) >0 ⧻ nextErr
                  | × (=0 ⧻ ⊙⊙.) × (< ⧻ toks .) ¬ ≍ □")" ⊡ . toks
                  )
                  err ← ⊙⊙.
                  args ← ⊙.
                  pos ← .
                  ⨬(
                    ⨬(
                      pos ← +1 pos
                      expected ← ⨬(⨬(⨬(¯1|3) ≍ "clamp" fnName|2) ↥ (≍ "min" fnName) ↥ (≍ "max" fnName) (≍ "pow" fnName)|1) ≍ "abs" fnName
                      ⨬(
                        ⨬(
                          [□ 0 □ pos □ "arity_mismatch"]
                        | out ← ⨬(
                            ⨬(
                              ⨬(
                                ⨬(
                                  ↧ (↥ (⊡0 args) (⊡1 args)) (⊡2 args)
                                | ⁿ (⊡1 args) (⊡0 args)
                                ) ≍ "pow" fnName
                              | ↥ (⊡0 args) (⊡1 args)
                              ) ≍ "max" fnName
                            | ↧ (⊡0 args) (⊡1 args)
                            ) ≍ "min" fnName
                          | ⌵ ⊡0 args
                          ) ≍ "abs" fnName
                          ⨬(
                            [□ out □ pos □ ""]
                          | [□ 0 □ pos □ "division_by_zero"]
                          ) ↥ (= ∞ ⌵ out) (≠ out out)
                        ) = expected ⧻ args
                      | [□ 0 □ pos □ "unknown_function"]
                      ) <0 expected
                    | [□ 0 □ pos □ "syntax_error"]
                    ) ↥ (≥ ⧻ toks pos) (¬ ≍ □")" ⊡ pos toks)
                  | [□ 0 □ pos □ err]
                  ) >0 ⧻ err
                ) IsIdent fnName
              | [□ 0 □ pos □ "syntax_error"]
              ) ≥ ⧻ toks pos
            ) ≍ "call" head
          | # Lexical binding: (let name val body)
            ⨬(
              ident ← ⊔ ⊡ pos toks
              pos ← +1 pos
              ⨬(
                [□ 0 □ pos □ "syntax_error"]
              | r1 ← EvalStep [□ toks □ pos □ env]
                ⨬(
                  childEnv ← insert ident (⊔ ⊡0 r1) env
                  r2 ← EvalStep [□ toks □ (⊔ ⊡1 r1) □ childEnv]
                  ⨬(
                    endPos ← ⊔ ⊡1 r2
                    ⨬(
                      [□ (⊔ ⊡0 r2) □ (+1 endPos) □ ""]
                    | [□ 0 □ endPos □ "syntax_error"]
                    ) ↥ (≥ ⧻ toks endPos) (¬ ≍ □")" ⊡ endPos toks)
                  | r2
                  ) >0 ⧻ ⊔ ⊡2 r2
                | r1
                ) >0 ⧻ ⊔ ⊡2 r1
              ) IsIdent ident
            | [□ 0 □ pos □ "syntax_error"]
            ) ≍ "let" head
        | [□ 0 □ pos □ "syntax_error"]
        ) ↥ (≥ ⧻ toks pos) (≍ □")" ⊡ pos toks)
      ) ≍ "(" tok
    | [□ 0 □ pos □ "syntax_error"]
    ) ≍ ")" tok
  | [□ 0 □ pos □ "syntax_error"]
  ) ≥ ⧻ toks pos
)

TrimLine ← (
  s ← .
  nonWs ← ¬ ↥ (= @\s s) ↥ (= @\t s) (= @\r s)
  idxs ← ⊚ nonWs
  ⨬(
    st ← ⊢ idxs
    en ← +1 ⊣ idxs
    ↘ st ↙ en s
  | ""
  ) =0 ⧻ idxs
)

EvaluateLines ← (
  raw ← .
  lines ← ⊜□ (≠ @\n raw) raw
  out ← []
  ≡(
    line ← TrimLine ⊔
    ⨬(
      toks ← Tokenize line
      r ← EvalStep [□ toks □ 0 □ (map [] [])]
      err ← ⊔ ⊡2 r
      endPos ← ⊔ ⊡1 r
      val ← ⊔ ⊡0 r
      ⨬(
        ⨬(
          □ $"ok _" FormatFixed6 val
        | □ "error syntax_error"
        ) ≠ ⧻ toks endPos
      | □ $"error _" err
      ) >0 ⧻ err
    | □ ""
    ) ↥ (=0 ⧻ line) (= @# ⊢ ⊂ line " ")
  ) lines
  ▽ ≡(>0 ⧻ ⊔) .
)
