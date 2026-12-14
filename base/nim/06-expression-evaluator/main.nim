import std/[math, os, strutils]

type
  ErrorKind = enum
    ekSyntax = "syntax_error"
    ekUnbound = "unbound_variable"
    ekUnknownFn = "unknown_function"
    ekArity = "arity_mismatch"
    ekDivZero = "division_by_zero"

  EvalFailure = object of CatchableError
    kind: ErrorKind

  BinOp = enum
    opAdd, opSub, opMul, opDiv

  ExprKind = enum
    exNum, exVar, exNeg, exBin, exLet, exCall

  Expr = ref object
    case kind: ExprKind
    of exNum:
      numVal: float64
    of exVar:
      varName: string
    of exNeg:
      inner: Expr
    of exBin:
      op: BinOp
      left: Expr
      right: Expr
    of exLet:
      letName: string
      letVal: Expr
      letBody: Expr
    of exCall:
      fnName: string
      args: seq[Expr]

  Parser = object
    tokens: seq[string]
    pos: int

proc raiseFail(kind: ErrorKind) {.noreturn.} =
  var e = newException(EvalFailure, $kind)
  e.kind = kind
  raise e

proc isWhitespace(ch: char): bool {.inline.} =
  ch in {' ', '\t', '\r', '\n', '\v', '\f'}

proc tokenize(line: string): seq[string] =
  result = @[]
  var i = 0
  let n = line.len
  while i < n:
    let ch = line[i]
    if isWhitespace(ch):
      inc i
      continue
    if ch == '(' or ch == ')':
      result.add($ch)
      inc i
      continue
    let start = i
    while i < n and not isWhitespace(line[i]) and line[i] != '(' and line[i] != ')':
      inc i
    result.add(line[start ..< i])

proc isIdent(tok: string): bool =
  if tok.len == 0:
    return false
  let first = tok[0]
  if not (first in {'A'..'Z', 'a'..'z', '_'}):
    return false
  for i in 1 ..< tok.len:
    if tok[i] notin {'A'..'Z', 'a'..'z', '0'..'9', '_'}:
      return false
  true

proc isNumber(tok: string): bool =
  if tok.len == 0:
    return false
  var start = 0
  if tok[0] == '-':
    if tok.len == 1:
      return false
    start = 1
  var dotPos = -1
  for i in start ..< tok.len:
    let ch = tok[i]
    if ch == '.':
      if dotPos != -1:
        return false
      dotPos = i
    elif ch notin {'0'..'9'}:
      return false
  if dotPos != -1:
    return dotPos > start and dotPos < tok.len - 1
  true

proc parseExpr(p: var Parser): Expr =
  if p.pos >= p.tokens.len:
    raiseFail(ekSyntax)

  let tok = p.tokens[p.pos]
  inc p.pos

  if tok == ")":
    raiseFail(ekSyntax)

  if tok != "(":
    if isNumber(tok):
      try:
        return Expr(kind: exNum, numVal: parseFloat(tok))
      except ValueError:
        raiseFail(ekSyntax)
    if isIdent(tok):
      return Expr(kind: exVar, varName: tok)
    raiseFail(ekSyntax)

  if p.pos >= p.tokens.len or p.tokens[p.pos] == ")":
    raiseFail(ekSyntax)

  let head = p.tokens[p.pos]
  inc p.pos

  if head == "let":
    if p.pos >= p.tokens.len:
      raiseFail(ekSyntax)
    let name = p.tokens[p.pos]
    inc p.pos
    if not isIdent(name):
      raiseFail(ekSyntax)
    let valExpr = parseExpr(p)
    let bodyExpr = parseExpr(p)
    if p.pos >= p.tokens.len or p.tokens[p.pos] != ")":
      raiseFail(ekSyntax)
    inc p.pos
    return Expr(kind: exLet, letName: name, letVal: valExpr, letBody: bodyExpr)

  if head == "call":
    if p.pos >= p.tokens.len:
      raiseFail(ekSyntax)
    let name = p.tokens[p.pos]
    inc p.pos
    if not isIdent(name):
      raiseFail(ekSyntax)
    var args: seq[Expr] = @[]
    while p.pos < p.tokens.len and p.tokens[p.pos] != ")":
      args.add(parseExpr(p))
    if p.pos >= p.tokens.len or p.tokens[p.pos] != ")":
      raiseFail(ekSyntax)
    inc p.pos
    return Expr(kind: exCall, fnName: name, args: args)

  if head in ["neg", "+", "-", "*", "/"]:
    var args: seq[Expr] = @[]
    while p.pos < p.tokens.len and p.tokens[p.pos] != ")":
      args.add(parseExpr(p))
    if p.pos >= p.tokens.len or p.tokens[p.pos] != ")":
      raiseFail(ekSyntax)
    inc p.pos
    if head == "neg":
      if args.len != 1:
        raiseFail(ekArity)
      return Expr(kind: exNeg, inner: args[0])
    if args.len != 2:
      raiseFail(ekArity)
    let op = case head
      of "+": opAdd
      of "-": opSub
      of "*": opMul
      else: opDiv
    return Expr(kind: exBin, op: op, left: args[0], right: args[1])

  raiseFail(ekSyntax)

proc parseLine(line: string): Expr =
  var parser = Parser(tokens: tokenize(line), pos: 0)
  result = parseExpr(parser)
  if parser.pos != parser.tokens.len:
    raiseFail(ekSyntax)

proc isFinite(x: float64): bool {.inline.} =
  classify(x) notin {fcNan, fcInf, fcNegInf}

proc eval(expr: Expr, env: var seq[(string, float64)]): float64 =
  case expr.kind
  of exNum:
    expr.numVal
  of exVar:
    for i in countdown(env.len - 1, 0):
      if env[i][0] == expr.varName:
        return env[i][1]
    raiseFail(ekUnbound)
  of exNeg:
    let v = -eval(expr.inner, env)
    if not isFinite(v):
      raiseFail(ekDivZero)
    v
  of exBin:
    let l = eval(expr.left, env)
    let r = eval(expr.right, env)
    let outVal = case expr.op
      of opAdd: l + r
      of opSub: l - r
      of opMul: l * r
      of opDiv:
        if r == 0.0:
          raiseFail(ekDivZero)
        l / r
    if not isFinite(outVal):
      raiseFail(ekDivZero)
    outVal
  of exLet:
    let v = eval(expr.letVal, env)
    env.add((expr.letName, v))
    try:
      eval(expr.letBody, env)
    finally:
      discard env.pop()
  of exCall:
    let expected = case expr.fnName
      of "abs": 1
      of "min", "max", "pow": 2
      of "clamp": 3
      else:
        raiseFail(ekUnknownFn)
    if expr.args.len != expected:
      raiseFail(ekArity)
    var vals = newSeqOfCap[float64](expr.args.len)
    for arg in expr.args:
      vals.add(eval(arg, env))
    let outVal = case expr.fnName
      of "abs": abs(vals[0])
      of "min": min(vals[0], vals[1])
      of "max": max(vals[0], vals[1])
      of "pow":
        let base = vals[0]
        let exp = vals[1]
        if base == 0.0 and exp < 0.0:
          raiseFail(ekDivZero)
        if base < 0.0 and exp != trunc(exp):
          raiseFail(ekDivZero)
        pow(base, exp)
      else:
        min(max(vals[0], vals[1]), vals[2])
    if not isFinite(outVal):
      raiseFail(ekDivZero)
    outVal

proc main() =
  if paramCount() < 1:
    stderr.writeLine("Usage: main <input_file>")
    quit(1)

  let content = readFile(paramStr(1))
  var envStack: seq[(string, float64)] = @[]
  var outBuf = newStringOfCap(1024)

  for raw in content.splitLines():
    let line = raw.strip()
    if line.len == 0 or line.startsWith("#"):
      continue
    envStack.setLen(0)
    try:
      let val = eval(parseLine(line), envStack)
      let normalized = if abs(val) < 1e-12: 0.0 else: val
      var formatted = formatFloat(normalized, ffDecimal, 6)
      if formatted == "-0.000000":
        formatted = "0.000000"
      outBuf.add("ok ")
      outBuf.add(formatted)
      outBuf.add('\n')
    except EvalFailure as e:
      outBuf.add("error ")
      outBuf.add($e.kind)
      outBuf.add('\n')
    except CatchableError:
      outBuf.add("error syntax_error\n")

  if outBuf.len > 0:
    stdout.write(outBuf)

main()
