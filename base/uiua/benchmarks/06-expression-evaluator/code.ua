PadSix ← |1 (
  ⊂ ▽ : @0 ↥0 - : 6 ⧻ .
)

FormatFixedSix ← |1 (
  $"__._" ⊃(
    ⨬("" | "-") × ⊃(<0 | >0 ⌊ +0.5 × 1000000 ⌵)
  | ⌊ ÷ 1000000 ⌊ +0.5 × 1000000 ⌵
  | PadSix $"_" ◿ 1000000 ⌊ +0.5 × 1000000 ⌵
  ) ⨬(∘ | ◌ 0) < 1e-12 ⌵ .
)

IsWs ← |1 (
  ↥ ⊃(=@\s | ↥ ⊃(=@\t | ↥ ⊃(=@\n | =@\r)))
)

IsAlphaCode ← |1 (
  ↥ ⊃(× ⊃(≥65|≤90) | × ⊃(≥97|≤122))
)

IsIdentFirst ← |1 (
  ↥ ⊃(IsAlphaCode | =95)
)

IsIdentRest ← |1 (
  ↥ ⊃(IsIdentFirst | × ⊃(≥48|≤57))
)

IsIdent ← |1 (
  ⨬(
    × ⊃(IsIdentFirst ⊢ | /× IsIdentRest ↘1) - @\0
  | ◌ 0
  ) =0 ⧻ .
)

IsDigits ← |1 (
  ⨬(
    /× × ⊃(≥48|≤57) - @\0
  | ◌ 0
  ) =0 ⧻ .
)

CheckDotNumber ← |2 (
  × ⊃(IsDigits ↙ | IsDigits ↘ +1)
)

IsNumberBody ← |1 (
  ⨬(
    ⨬(
      ◌◌ 0
    | CheckDotNumber ⊃(⊢ ∘ | ⋅∘)
    ) =1 ⧻ .
  | ◌ IsDigits
  ) =0 ⧻ . ⊚ =@. .
)

IsNumber ← |1 (
  ⨬(
    IsNumberBody ⨬(∘ | ↘1) =@- ⊢ .
  | ◌ 0
  ) =0 ⧻ .
)

Tokenize ← |1 (
  ⨬(
    ⊜□ ⊃(¬ IsWs | ∘) /◇⊂ ≡(⨬(□ $"_" | □ $" _ ") ↥ ⊃(=@( | =@)) .)
  | ◌ []
  ) =0 ⧻ .
)

Toks ← |1 (°□ ⊡0)
Pos ← |1 (°□ ⊡1)
Names ← |1 (°□ ⊡2)
Vals ← |1 (°□ ⊡3)

ResVal ← |1 (°□ ⊡0)
ResPos ← |1 (°□ ⊡1)
ResErr ← |1 (°□ ⊡2)

MakeRes ← |3 ([⊃(□∘ | □⋅∘ | □⋅⋅∘)])
MakeErr ← |2 ([⊃(□0 | □∘ | □⋅∘)])

WithPos ← |2 (
  [⊃(⊡0 ⋅∘ | □∘ | ⊡2 ⋅∘ | ⊡3 ⋅∘)]
)

WithBinding ← |3 (
  [⊃(
    ⊡0 ⋅⋅∘
  | ⊡1 ⋅⋅∘
  | □ ⊂ ⊃(□∘ | Names ⋅⋅∘)
  | □ ⊂ ⊃(⋅∘ | Vals ⋅⋅∘)
  )]
)

IsFinite ← |1 (
  ¬ ↥ ⊃(= ∞ ⌵ | ≠ . .)
)

CheckFiniteRes ← |2 (
  ⨬(
    MakeErr ⊃(⋅∘ | "division_by_zero")
  | MakeRes ⊃(∘ | ⋅∘ | "")
  ) ⊃(IsFinite ∘ | ∘ | ⋅∘)
)

CurTok ← |1 (°□ ⊡ ⊃(Pos | Toks))
AtEnd ← |1 (≥ ⊃(⧻ Toks | Pos))
AtClose ← |1 (⨬(≍ ")" CurTok | ◌ 0) ⊃(AtEnd | ∘))
StepPos ← |1 (WithPos ⊃(+1 Pos | ∘))

LookupVar ← |2 (
  ⨬(
    MakeErr ⊃(Pos ⋅∘ | "unbound_variable")
  | MakeRes ⊃(⊡ ⊃(⊗ ⊃(□∘ | Names ⋅∘) | Vals ⋅∘) | Pos ⋅∘ | "")
  ) ⊃(< ⊃(⧻ Names ⋅∘ | ⊗ ⊃(□∘ | Names ⋅∘)) | ∘ | ⋅∘)
)

CanParseArg ← |1 (
  × ⊃(=0 ⧻ °□ ⊡2 | × ⊃(¬ AtEnd °□ ⊡1 | ¬ AtClose °□ ⊡1))
)

AppendArgRes ← |2 (
  ⨬(
    [⊃(
      □ ⊂ ⊃(°□ ⊡0 ⋅∘ | ResVal ∘)
    | □ WithPos ⊃(ResPos ∘ | °□ ⊡1 ⋅∘)
    | □ ""
    )]
  | [⊃(
      ⊡0 ⋅∘
    | □ WithPos ⊃(ResPos ∘ | °□ ⊡1 ⋅∘)
    | ⊡2 ∘
    )]
  ) ⊃(>0 ⧻ ResErr ∘ | ∘ | ⋅∘)
)

ParseArgs! ← (
  ⍢(AppendArgRes ⊃(^0 °□ ⊡1 | ∘) | CanParseArg) [⊃(□[] | □∘ | □"")]
)

ApplyBinOpVal ← |2 (
  ⨬(
    ⨬(
      ⨬(
        ÷ ⊃(⊡1 | ⊡0) ⋅∘
      | × ⊃(⊡0 | ⊡1) ⋅∘
      ) ⊃(≍ "*" ∘ | ∘ | ⋅∘)
    | - ⊃(⊡1 | ⊡0) ⋅∘
    ) ⊃(≍ "-" ∘ | ∘ | ⋅∘)
  | + ⊃(⊡0 | ⊡1) ⋅∘
  ) ⊃(≍ "+" ∘ | ∘ | ⋅∘)
)

ApplyBinOp ← |3 (
  ⨬(
    MakeErr ⊃(⋅⋅∘ | "arity_mismatch")
  | ⨬(
      CheckFiniteRes ⊃(ApplyBinOpVal ⊃(∘ | ⋅∘) | ⋅⋅∘)
    | MakeErr ⊃(⋅⋅∘ | "division_by_zero")
    ) ⊃(× ⊃(≍ "/" ∘ | =0 ⊡1 ⋅∘) | ∘ | ⋅∘ | ⋅⋅∘)
  ) ⊃(=2 ⧻ ⋅∘ | ∘ | ⋅∘ | ⋅⋅∘)
)

ApplyUnaryOrBin ← |3 (
  ⨬(
    ApplyBinOp
  | ⨬(
      MakeErr ⊃(⋅⋅∘ | "arity_mismatch")
    | CheckFiniteRes ⊃(¯ ⊢ ⋅∘ | ⋅⋅∘)
    ) ⊃(=1 ⧻ ⋅∘ | ∘ | ⋅∘ | ⋅⋅∘)
  ) ⊃(≍ "neg" ∘ | ∘ | ⋅∘ | ⋅⋅∘)
)

FinishOp ← |2 (
  ⨬(
    ⨬(
      MakeErr ⊃(Pos °□ ⊡1 ⋅∘ | "syntax_error")
    | ApplyUnaryOrBin ⊃(∘ | °□ ⊡0 ⋅∘ | +1 Pos °□ ⊡1 ⋅∘)
    ) ⊃(AtClose °□ ⊡1 ⋅∘ | ∘ | ⋅∘)
  | MakeErr ⊃(Pos °□ ⊡1 ⋅∘ | °□ ⊡2 ⋅∘)
  ) ⊃(>0 ⧻ °□ ⊡2 ⋅∘ | ∘ | ⋅∘)
)

ExpectedArity ← |1 (
  ⨬(
    ⨬(
      ⨬(◌ ¯1 | ◌ 3) ≍ "clamp" .
    | ◌ 2
    ) ↥ ⊃(≍ "min" | ↥ ⊃(≍ "max" | ≍ "pow")) .
  | ◌ 1
  ) ≍ "abs" .
)

ApplyPow ← |2 (
  ⨬(
    CheckFiniteRes ⊃(ⁿ ⊃(⊡1 | ⊡0) ∘ | ⋅∘)
  | MakeErr ⊃(⋅∘ | "division_by_zero")
  ) ⊃(↥ ⊃(× ⊃(=0 ⊡0 | <0 ⊡1) | × ⊃(<0 ⊡0 | ≠ ⊃(⊡1 | ⌊ ⊡1))) ∘ | ∘ | ⋅∘)
)

ApplyNonPowBuiltin ← |3 (
  ⨬(
    ⨬(
      ⨬(
        CheckFiniteRes ⊃(↧ ⊃(↥ ⊃(⊡0 | ⊡1) | ⊡2) ⋅∘ | ⋅⋅∘)
      | CheckFiniteRes ⊃(↥ ⊃(⊡0 | ⊡1) ⋅∘ | ⋅⋅∘)
      ) ⊃(≍ "max" ∘ | ∘ | ⋅∘ | ⋅⋅∘)
    | CheckFiniteRes ⊃(↧ ⊃(⊡0 | ⊡1) ⋅∘ | ⋅⋅∘)
    ) ⊃(≍ "min" ∘ | ∘ | ⋅∘ | ⋅⋅∘)
  | CheckFiniteRes ⊃(⌵ ⊡0 ⋅∘ | ⋅⋅∘)
  ) ⊃(≍ "abs" ∘ | ∘ | ⋅∘ | ⋅⋅∘)
)

ApplyBuiltin ← |3 (
  ⨬(
    ⨬(
      ⨬(
        ApplyNonPowBuiltin
      | ApplyPow ⊃(⋅∘ | ⋅⋅∘)
      ) ⊃(≍ "pow" ∘ | ∘ | ⋅∘ | ⋅⋅∘)
    | MakeErr ⊃(⋅⋅∘ | "arity_mismatch")
    ) ⊃(≠ ⊃(ExpectedArity ∘ | ⧻ ⋅∘) | ∘ | ⋅∘ | ⋅⋅∘)
  | MakeErr ⊃(⋅⋅∘ | "unknown_function")
  ) ⊃(<0 ExpectedArity ∘ | ∘ | ⋅∘ | ⋅⋅∘)
)

FinishCall ← |2 (
  ⨬(
    ⨬(
      MakeErr ⊃(Pos °□ ⊡1 ⋅∘ | "syntax_error")
    | ApplyBuiltin ⊃(∘ | °□ ⊡0 ⋅∘ | +1 Pos °□ ⊡1 ⋅∘)
    ) ⊃(AtClose °□ ⊡1 ⋅∘ | ∘ | ⋅∘)
  | MakeErr ⊃(Pos °□ ⊡1 ⋅∘ | °□ ⊡2 ⋅∘)
  ) ⊃(>0 ⧻ °□ ⊡2 ⋅∘ | ∘ | ⋅∘)
)

EvalLetClose ← |2 (
  # Stack: r2, st2
  ⨬(
    ⨬(
      MakeErr ⊃(ResPos ∘ | "syntax_error")
    | MakeRes ⊃(ResVal ∘ | +1 ResPos ∘ | "")
    ) ⊃(AtClose WithPos ⊃(ResPos ∘ | ⋅∘) | ∘ | ⋅∘)
  | ∘
  ) ⊃(>0 ⧻ ResErr ∘ | ∘ | ⋅∘)
)

IsOpHead ← |1 (
  ↥ ⊃(≍ "neg" | ↥ ⊃(≍ "+" | ↥ ⊃(≍ "-" | ↥ ⊃(≍ "*" | ≍ "/"))))
)

EvalAtom ← |2 (
  # Stack: tok, st1
  ⨬(
    ⨬(
      MakeErr ⊃(Pos ⋅∘ | "syntax_error")
    | LookupVar
    ) ⊃(IsIdent ∘ | ∘ | ⋅∘)
  | MakeRes ⊃(⋕ ∘ | Pos ⋅∘ | "")
  ) ⊃(IsNumber ∘ | ∘ | ⋅∘)
)

EvalStep ← |1 (
  ⨬(
    ⨬(
      ⨬(
        EvalAtom
      | ⨬(
          ⨬(
            ⨬(
              ⨬(
                MakeErr ⊃(Pos ⋅∘ | "syntax_error")
              | FinishOp ⊃(∘ | ParseArgs!EvalStep ⋅∘)
              ) ⊃(IsOpHead ∘ | ∘ | ⋅∘)
            | ⨬(
                ⨬(
                  MakeErr ⊃(Pos ⋅∘ | "syntax_error")
                | FinishCall ⊃(∘ | ParseArgs!EvalStep ⋅∘)
                ) ⊃(IsIdent ∘ | ∘ | ⋅∘) ⊃(CurTok | StepPos) ⋅∘
              | MakeErr ⊃(Pos ⋅∘ | "syntax_error")
              ) ⊃(AtEnd ⋅∘ | ∘ | ⋅∘)
            ) ⊃(≍ "call" ∘ | ∘ | ⋅∘)
          | ⨬(
              ⨬(
                MakeErr ⊃(Pos ⋅∘ | "syntax_error")
              | ⨬(
                  EvalLetClose ⊃(
                    EvalStep WithBinding ⊃(∘ | ResVal ⋅∘ | WithPos ⊃(ResPos ⋅∘ | ⋅⋅∘))
                  | ⋅⋅∘
                  )
                | ⋅∘
                ) ⊃(>0 ⧻ ResErr ⋅∘ | ∘ | ⋅∘ | ⋅⋅∘) ⊃(∘ | EvalStep ⋅∘ | ⋅∘)
              ) ⊃(IsIdent ∘ | ∘ | ⋅∘) ⊃(CurTok | StepPos) ⋅∘
            | MakeErr ⊃(Pos ⋅∘ | "syntax_error")
            ) ⊃(AtEnd ⋅∘ | ∘ | ⋅∘)
          ) ⊃(≍ "let" ∘ | ∘ | ⋅∘) ⊃(CurTok | StepPos) ⋅∘
        | MakeErr ⊃(Pos ⋅∘ | "syntax_error")
        ) ⊃(↥ ⊃(AtEnd | AtClose) ⋅∘ | ∘ | ⋅∘)
      ) ⊃(≍ "(" ∘ | ∘ | ⋅∘)
    | MakeErr ⊃(Pos ⋅∘ | "syntax_error")
    ) ⊃(≍ ")" ∘ | ∘ | ⋅∘) ⊃(CurTok | StepPos)
  | MakeErr ⊃(Pos | "syntax_error")
  ) ⊃(AtEnd | ∘)
)

TrimLine ← |1 (
  ⨬(
    ↘ ⊃(⊢ ∘ | ↙ ⊃(+1 ⊣ ∘ | ⋅∘))
  | ◌◌ ""
  ) ⊃(=0 ⧻ ∘ | ∘ | ⋅∘) ⊃(⊚ ¬ IsWs | ∘)
)

FormatLineRes ← |2 (
  ⨬(
    ⨬(
      □ $"ok _" FormatFixedSix ResVal ⋅∘
    | ◌◌ □ "error syntax_error"
    ) ⊃(≠ ⊃(∘ | ResPos ⋅∘) | ∘ | ⋅∘)
  | □ $"error _" ResErr ⋅∘
  ) ⊃(>0 ⧻ ResErr ⋅∘ | ∘ | ⋅∘)
)

EvalOneLine ← |1 (
  FormatLineRes ⊃(⧻ | EvalStep [⊃(□∘ | □0 | □[] | □[])]) Tokenize
)

EvaluateLines ← |1 (
  ⨬(
    ▽ ⊃(≡(>0 ⧻ °□) | ∘) ≡(
      ⨬(
        EvalOneLine
      | ◌ □ ""
      ) ⊃(↥ ⊃(=0 ⧻ | =@# ⊢ ⊂ : " ") | ∘) TrimLine °□
    ) ⊜□ ≠@\n .
  | ◌ []
  ) =0 ⧻ .
)
