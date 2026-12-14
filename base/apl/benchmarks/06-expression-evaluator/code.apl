∇ r ← IsIdent tok ;codes;c0;rest
  ⎕IO ← 1
  r ← 0
  →(0=⍴tok)/0
  codes ← ⎕UCS tok
  c0 ← codes[1]
  →(~(((c0≥65)∧(c0≤90))∨((c0≥97)∧(c0≤122))∨(c0=95)))/0
  rest ← 1↓codes
  r ← ∧/ (((rest≥65)∧(rest≤90))∨((rest≥97)∧(rest≤122))∨((rest≥48)∧(rest≤57))∨(rest=95))
∇

∇ r ← IsDigits text ;codes
  ⎕IO ← 1
  r ← 0
  →(0=⍴text)/0
  codes ← ⎕UCS text
  r ← ∧/ (codes≥48)∧(codes≤57)
∇

∇ r ← IsNumber tok ;body;dots;pos
  ⎕IO ← 1
  r ← 0
  →(0=⍴tok)/0
  body ← tok
  →(body[1]≠'-')/LBody
  body ← 1↓body
LBody: dots ← (body='.')/⍳⍴body
  →(0=⍴dots)/LInt
  →(1≠⍴dots)/0
  pos ← dots[1]
  r ← (IsDigits (pos-1)↑body) ∧ (IsDigits pos↓body)
  →0
LInt: r ← IsDigits body
∇

∇ v ← ParseNum tok ;s
  ⎕IO ← 1
  s ← tok
  →(s[1]≠'-')/LEval
  s[1] ← '¯'
LEval: v ← ⍎s
∇

∇ s ← FormatFixed6 v ;clean;raw;idx
  ⎕IO ← 1
  clean ← v
  →((|clean)≥1E¯12)/LFmt
  clean ← 0
LFmt: raw ← (0 6 ⍕ clean)
  raw ← (raw≠' ')/raw
  idx ← (raw='¯')/⍳⍴raw
  →(0=⍴idx)/LNeg0
  raw[idx] ← '-'
LNeg0: →(~raw≡'-0.000000')/LDone
  raw ← '0.000000'
LDone: s ← raw
∇

∇ toks ← Tokenize line ;i;n;c;start;ws
  ⎕IO ← 1
  ws ← ' ',(⎕UCS 9),(⎕UCS 10),(⎕UCS 13)
  toks ← 0⍴⊂''
  n ← ⍴line
  i ← 1
LLoop: →(i>n)/0
  c ← line[i]
  →(c∊ws)/LSkip
  →(c∊'()')/LParen
  start ← i
LScan: →(i>n)/LEmit
  →((line[i]∊ws)∨(line[i]∊'()'))/LEmit
  i ← i + 1
  →LScan
LEmit: toks ← toks, ⊂(start-1)↓(i-1)↑line
  →LLoop
LParen: toks ← toks, ⊂,c
  i ← i + 1
  →LLoop
LSkip: i ← i + 1
  →LLoop
∇

∇ res ← EvalStep state ;toks;pos;names;vals;tok;head;ident;r1;r2;fnName;args;expected;out;v1;v2;v3;k;found
  ⎕IO ← 1
  toks ← ⊃state[1]
  pos ← ⊃state[2]
  names ← ⊃state[3]
  vals ← ⊃state[4]
  →(pos≤⍴toks)/LHasTok
  res ← (⊂0), (⊂pos), (⊂'syntax_error')
  →0
LHasTok: tok ← ⊃toks[pos]
  pos ← pos + 1
  →(~tok≡')')/LNotClose
  res ← (⊂0), (⊂pos), (⊂'syntax_error')
  →0
LNotClose: →(tok≡'(')/LList
  →(~IsNumber tok)/LVar
  res ← (⊂ParseNum tok), (⊂pos), (⊂'')
  →0
LVar: →(~IsIdent tok)/LBadAtom
  k ← ⍴names
LFind: →(k<1)/LUnbound
  →((⊃names[k])≡tok)/LFound
  k ← k - 1
  →LFind
LFound: res ← (⊂vals[k]), (⊂pos), (⊂'')
  →0
LUnbound: res ← (⊂0), (⊂pos), (⊂'unbound_variable')
  →0
LBadAtom: res ← (⊂0), (⊂pos), (⊂'syntax_error')
  →0

LList: →((pos>⍴toks)∨((⊃toks[pos])≡')'))/LBadAtom
  head ← ⊃toks[pos]
  pos ← pos + 1
  →(~head≡'let')/LCheckCall
  →(pos>⍴toks)/LBadAtom
  ident ← ⊃toks[pos]
  pos ← pos + 1
  →(~IsIdent ident)/LBadAtom
  r1 ← EvalStep (⊂toks),(⊂pos),(⊂names),(⊂vals)
  →(0≠⍴⊃r1[3])/LProp1
  r2 ← EvalStep (⊂toks),(⊂⊃r1[2]),(⊂names,⊂ident),(⊂vals,⊃r1[1])
  →(0≠⍴⊃r2[3])/LProp2
  pos ← ⊃r2[2]
  →((pos>⍴toks)∨(~(⊃toks[pos])≡')'))/LBadAtom
  res ← (⊂⊃r2[1]), (⊂pos+1), (⊂'')
  →0
LProp1: res ← r1 ⋄ →0
LProp2: res ← r2 ⋄ →0

LCheckCall: →(~head≡'call')/LCheckOp
  →(pos>⍴toks)/LBadAtom
  fnName ← ⊃toks[pos]
  pos ← pos + 1
  →(~IsIdent fnName)/LBadAtom
  args ← 0⍴0
LCallArgs: →((pos>⍴toks)∨((⊃toks[pos])≡')'))/LCallEnd
  r1 ← EvalStep (⊂toks),(⊂pos),(⊂names),(⊂vals)
  →(0≠⍴⊃r1[3])/LProp1
  args ← args, ⊃r1[1]
  pos ← ⊃r1[2]
  →LCallArgs
LCallEnd: →((pos>⍴toks)∨(~(⊃toks[pos])≡')'))/LBadAtom
  pos ← pos + 1
  expected ← ¯1
  →(~fnName≡'abs')/LC1 ⋄ expected ← 1
LC1: →(~(fnName≡'min')∨(fnName≡'max')∨(fnName≡'pow'))/LC2 ⋄ expected ← 2
LC2: →(~fnName≡'clamp')/LC3 ⋄ expected ← 3
LC3: →(expected≥0)/LCArity
  res ← (⊂0), (⊂pos), (⊂'unknown_function')
  →0
LCArity: →((⍴args)=expected)/LCRun
  res ← (⊂0), (⊂pos), (⊂'arity_mismatch')
  →0
LCRun: →(~fnName≡'abs')/LMin ⋄ out ← |args[1] ⋄ →LCheckFin
LMin: →(~fnName≡'min')/LMax ⋄ out ← args[1]⌊args[2] ⋄ →LCheckFin
LMax: →(~fnName≡'max')/LPow ⋄ out ← args[1]⌈args[2] ⋄ →LCheckFin
LPow: →(~fnName≡'pow')/LClamp
  →((args[1]=0)∧(args[2]<0))/LDivZero
  →((args[1]<0)∧(args[2]≠⌊args[2]))/LDivZero
  out ← args[1] * args[2]
  →LCheckFin
LClamp: out ← (args[1]⌈args[2])⌊args[3]
LCheckFin: res ← (⊂out), (⊂pos), (⊂'')
  →0

LCheckOp: →(~((head≡'neg')∨(head≡'+')∨(head≡'-')∨(head≡'*')∨(head≡'/')))/LBadAtom
  args ← 0⍴0
LOpArgs: →((pos>⍴toks)∨((⊃toks[pos])≡')'))/LOpEnd
  r1 ← EvalStep (⊂toks),(⊂pos),(⊂names),(⊂vals)
  →(0≠⍴⊃r1[3])/LProp1
  args ← args, ⊃r1[1]
  pos ← ⊃r1[2]
  →LOpArgs
LOpEnd: →((pos>⍴toks)∨(~(⊃toks[pos])≡')'))/LBadAtom
  pos ← pos + 1
  →(~head≡'neg')/LBin
  →((⍴args)=1)/LNegOk
  res ← (⊂0), (⊂pos), (⊂'arity_mismatch')
  →0
LNegOk: res ← (⊂-args[1]), (⊂pos), (⊂'')
  →0
LBin: →((⍴args)=2)/LBinOk
  res ← (⊂0), (⊂pos), (⊂'arity_mismatch')
  →0
LBinOk: v1 ← args[1] ⋄ v2 ← args[2]
  →(~head≡'+')/LSub ⋄ out ← v1 + v2 ⋄ →LCheckFin
LSub: →(~head≡'-')/LMul ⋄ out ← v1 - v2 ⋄ →LCheckFin
LMul: →(~head≡'*')/LDiv ⋄ out ← v1 × v2 ⋄ →LCheckFin
LDiv: →(v2=0)/LDivZero
  out ← v1 ÷ v2
  →LCheckFin
LDivZero: res ← (⊂0), (⊂pos), (⊂'division_by_zero')
∇

∇ outLines ← EvaluateLines text ;rawLines;i;line;ws;toks;r;err;pos
  ⎕IO ← 1
  ws ← ' ',(⎕UCS 9),(⎕UCS 13)
  rawLines ← (text≠⎕UCS 10) ⊂ text
  outLines ← 0⍴⊂''
  i ← 1
LLoop: →(i>⍴rawLines)/0
  line ← ⊃rawLines[i]
  line ← (∨\~line∊ws)/line
  line ← (⌽∨\~⌽line∊ws)/line
  →((0=⍴line)∨(line[1]='#'))/LNext
  toks ← Tokenize line
  r ← EvalStep (⊂toks),(⊂1),(⊂0⍴⊂''),(⊂0⍴0)
  err ← ⊃r[3]
  pos ← ⊃r[2]
  →(0≠⍴err)/LErr
  →(pos≤⍴toks)/LSynErr
  outLines ← outLines, ⊂'ok ',(FormatFixed6 ⊃r[1])
  →LNext
LSynErr: outLines ← outLines, ⊂'error syntax_error'
  →LNext
LErr: outLines ← outLines, ⊂'error ',err
LNext: i ← i + 1
  →LLoop
∇
