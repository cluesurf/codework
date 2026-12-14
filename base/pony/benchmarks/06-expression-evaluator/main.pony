use "files"

class ExprNum
  let value: F64
  new create(v: F64) => value = v

class ExprVar
  let name: String
  new create(n: String) => name = n

class ExprNeg
  let inner: Expr
  new create(e: Expr) => inner = e

class ExprBin
  let op: U8
  let left: Expr
  let right: Expr
  new create(o: U8, l: Expr, r: Expr) =>
    op = o
    left = l
    right = r

class ExprLet
  let name: String
  let value: Expr
  let body: Expr
  new create(n: String, v: Expr, b: Expr) =>
    name = n
    value = v
    body = b

class ExprCall
  let name: String
  let args: Array[Expr]
  new create(n: String, a: Array[Expr]) =>
    name = n
    args = a

type Expr is (ExprNum | ExprVar | ExprNeg | ExprBin | ExprLet | ExprCall)

class EvalOk
  let value: F64
  new create(v: F64) => value = v

class EvalErr
  let kind: String
  new create(k: String) => kind = k

type ParseResult is (Expr | EvalErr)
type EvalResult is (EvalOk | EvalErr)

class EnvNode
  let name: String
  let value: F64
  let parent: (EnvNode | None)

  new create(n: String, v: F64, p: (EnvNode | None) = None) =>
    name = n
    value = v
    parent = p

  fun lookup(target: String): (F64 | None) =>
    if name == target then
      value
    else
      match parent
      | let p: EnvNode => p.lookup(target)
      else
        None
      end
    end

class SexpParser
  let _tokens: Array[String]
  var _pos: USize = 0

  new create(tokens: Array[String]) =>
    _tokens = tokens

  fun ref parse(): ParseResult =>
    match _parse_expr()
    | let err: EvalErr => err
    | let expr: Expr =>
      if _pos != _tokens.size() then
        EvalErr("syntax_error")
      else
        expr
      end
    end

  fun ref _parse_expr(): ParseResult =>
    if _pos >= _tokens.size() then
      return EvalErr("syntax_error")
    end
    let tok =
      try
        let t = _tokens(_pos)?
        _pos = _pos + 1
        t
      else
        return EvalErr("syntax_error")
      end

    if tok == ")" then
      return EvalErr("syntax_error")
    end

    if tok != "(" then
      if _is_number_token(tok) then
        try
          return ExprNum(tok.f64()?)
        else
          return EvalErr("syntax_error")
        end
      elseif _is_ident(tok) then
        return ExprVar(tok)
      else
        return EvalErr("syntax_error")
      end
    end

    let head =
      try
        let h = _tokens(_pos)?
        if h == ")" then
          return EvalErr("syntax_error")
        end
        _pos = _pos + 1
        h
      else
        return EvalErr("syntax_error")
      end

    if head == "let" then
      let name =
        try
          let n = _tokens(_pos)?
          _pos = _pos + 1
          n
        else
          return EvalErr("syntax_error")
        end
      if not _is_ident(name) then
        return EvalErr("syntax_error")
      end
      let val_expr =
        match _parse_expr()
        | let err: EvalErr => return err
        | let e: Expr => e
        end
      let body_expr =
        match _parse_expr()
        | let err: EvalErr => return err
        | let e: Expr => e
        end
      if not _consume_rparen() then
        return EvalErr("syntax_error")
      end
      return ExprLet(name, val_expr, body_expr)
    elseif head == "call" then
      let name =
        try
          let n = _tokens(_pos)?
          _pos = _pos + 1
          n
        else
          return EvalErr("syntax_error")
        end
      if not _is_ident(name) then
        return EvalErr("syntax_error")
      end
      let args = Array[Expr]
      while (_pos < _tokens.size()) and (_peek() != ")") do
        match _parse_expr()
        | let err: EvalErr => return err
        | let e: Expr => args.push(e)
        end
      end
      if not _consume_rparen() then
        return EvalErr("syntax_error")
      end
      return ExprCall(name, args)
    elseif (head == "neg") or (head == "+") or (head == "-") or (head == "*") or (head == "/") then
      let args = Array[Expr]
      while (_pos < _tokens.size()) and (_peek() != ")") do
        match _parse_expr()
        | let err: EvalErr => return err
        | let e: Expr => args.push(e)
        end
      end
      if not _consume_rparen() then
        return EvalErr("syntax_error")
      end
      if head == "neg" then
        if args.size() != 1 then
          return EvalErr("arity_mismatch")
        end
        try
          return ExprNeg(args(0)?)
        else
          return EvalErr("syntax_error")
        end
      else
        if args.size() != 2 then
          return EvalErr("arity_mismatch")
        end
        try
          let op = head(0)?
          return ExprBin(op, args(0)?, args(1)?)
        else
          return EvalErr("syntax_error")
        end
      end
    end

    EvalErr("syntax_error")

  fun _peek(): String =>
    try
      _tokens(_pos)?
    else
      ""
    end

  fun ref _consume_rparen(): Bool =>
    try
      if _tokens(_pos)? == ")" then
        _pos = _pos + 1
        return true
      end
    end
    false

  fun _is_ident(s: String): Bool =>
    if s.size() == 0 then
      return false
    end
    var i: USize = 0
    for b in s.values() do
      let is_alpha = ((b >= 'A') and (b <= 'Z')) or ((b >= 'a') and (b <= 'z')) or (b == '_')
      let is_digit = (b >= '0') and (b <= '9')
      if i == 0 then
        if not is_alpha then
          return false
        end
      else
        if (not is_alpha) and (not is_digit) then
          return false
        end
      end
      i = i + 1
    end
    true

  fun _is_number_token(s: String): Bool =>
    let len = s.size()
    if len == 0 then
      return false
    end
    var i: USize = 0
    try
      if s(0)? == '-' then
        i = 1
      end
      var int_digits: USize = 0
      while (i < len) and (s(i)? >= '0') and (s(i)? <= '9') do
        int_digits = int_digits + 1
        i = i + 1
      end
      if int_digits == 0 then
        return false
      end
      if i == len then
        return true
      end
      if s(i)? != '.' then
        return false
      end
      i = i + 1
      var frac_digits: USize = 0
      while (i < len) and (s(i)? >= '0') and (s(i)? <= '9') do
        frac_digits = frac_digits + 1
        i = i + 1
      end
      (i == len) and (frac_digits > 0)
    else
      false
    end

actor Main
  new create(env: Env) =>
    let input_path =
      try
        env.args(1)?
      else
        env.err.print("Usage: main <input_file>")
        env.exitcode(1)
        return
      end

    let text: String =
      match OpenFile(FilePath(FileAuth(env.root), input_path))
      | let file: File =>
        let buf = file.read(file.size())
        file.dispose()
        String.from_array(consume buf)
      else
        env.err.print("Failed to open input file: " + input_path)
        env.exitcode(1)
        return
      end

    for raw_line in text.split_by("\n").values() do
      let line_mut = raw_line.clone()
      line_mut.strip()
      let line: String = consume line_mut
      if (line.size() == 0) or (try line(0)? == '#' else false end) then
        continue
      end
      let tokens = _tokenize(line)
      let parser = SexpParser(tokens)
      match parser.parse()
      | let err: EvalErr =>
        env.out.print("error " + err.kind)
      | let expr: Expr =>
        match _eval(expr, None)
        | let err: EvalErr =>
          env.out.print("error " + err.kind)
        | let ok: EvalOk =>
          let norm = if ok.value.abs() < 1e-12 then 0.0 else ok.value end
          env.out.print("ok " + _fmt_fixed(norm, 6))
        end
      end
    end

  fun _tokenize(line: String): Array[String] =>
    let tokens = Array[String]
    let len = line.size()
    var i: USize = 0
    try
      while i < len do
        let ch = line(i)?
        if (ch == ' ') or (ch == '\t') or (ch == '\r') or (ch == '\n') then
          i = i + 1
        elseif (ch == '(') or (ch == ')') then
          tokens.push(String.from_utf32(ch.u32()))
          i = i + 1
        else
          let buf = String(16)
          while i < len do
            let c = line(i)?
            if (c == ' ') or (c == '\t') or (c == '\r') or (c == '\n') or (c == '(') or (c == ')') then
              break
            end
            buf.push(c)
            i = i + 1
          end
          tokens.push(buf.clone())
        end
      end
    end
    tokens

  fun _eval(expr: Expr, env: (EnvNode | None)): EvalResult =>
    match expr
    | let n: ExprNum => EvalOk(n.value)
    | let v: ExprVar =>
      match env
      | let node: EnvNode =>
        match node.lookup(v.name)
        | let f: F64 => EvalOk(f)
        else
          EvalErr("unbound_variable")
        end
      else
        EvalErr("unbound_variable")
      end
    | let neg: ExprNeg =>
      match _eval(neg.inner, env)
      | let ok: EvalOk => EvalOk(-ok.value)
      | let err: EvalErr => err
      end
    | let bin: ExprBin =>
      let l =
        match _eval(bin.left, env)
        | let ok: EvalOk => ok.value
        | let err: EvalErr => return err
        end
      let r =
        match _eval(bin.right, env)
        | let ok: EvalOk => ok.value
        | let err: EvalErr => return err
        end
      let out: F64 =
        if bin.op == '+' then
          l + r
        elseif bin.op == '-' then
          l - r
        elseif bin.op == '*' then
          l * r
        else
          if r == 0.0 then
            return EvalErr("division_by_zero")
          end
          l / r
        end
      if not out.finite() then
        return EvalErr("division_by_zero")
      end
      EvalOk(out)
    | let l: ExprLet =>
      let val =
        match _eval(l.value, env)
        | let ok: EvalOk => ok.value
        | let err: EvalErr => return err
        end
      _eval(l.body, EnvNode(l.name, val, env))
    | let c: ExprCall =>
      let expected: USize =
        if c.name == "abs" then
          1
        elseif (c.name == "min") or (c.name == "max") or (c.name == "pow") then
          2
        elseif c.name == "clamp" then
          3
        else
          return EvalErr("unknown_function")
        end
      if c.args.size() != expected then
        return EvalErr("arity_mismatch")
      end
      let vals = Array[F64](expected)
      for arg in c.args.values() do
        match _eval(arg, env)
        | let ok: EvalOk => vals.push(ok.value)
        | let err: EvalErr => return err
        end
      end
      let out: F64 =
        try
          if c.name == "abs" then
            vals(0)?.abs()
          elseif c.name == "min" then
            vals(0)?.min(vals(1)?)
          elseif c.name == "max" then
            vals(0)?.max(vals(1)?)
          elseif c.name == "pow" then
            vals(0)?.pow(vals(1)?)
          else
            vals(0)?.max(vals(1)?).min(vals(2)?)
          end
        else
          return EvalErr("division_by_zero")
        end
      if not out.finite() then
        return EvalErr("division_by_zero")
      end
      EvalOk(out)
    end

  fun _fmt_fixed(x: F64, decimals: USize): String =>
    let neg = x < 0.0
    var factor_u64: U64 = 1
    var d: USize = 0
    while d < decimals do
      factor_u64 = factor_u64 * 10
      d = d + 1
    end
    let factor_f = factor_u64.f64()
    let abs_x = x.abs()
    let whole_f = abs_x.floor()
    var whole = whole_f.u64()
    var frac = ((abs_x - whole_f) * factor_f).round().u64()
    if frac >= factor_u64 then
      whole = whole + 1
      frac = frac - factor_u64
    end
    let out = recover iso String(32) end
    if neg and ((whole > 0) or (frac > 0)) then
      out.push('-')
    end
    out.append(whole.string())
    if decimals > 0 then
      out.push('.')
      let frac_str = frac.string()
      var pad: USize = frac_str.size()
      while pad < decimals do
        out.push('0')
        pad = pad + 1
      end
      out.append(frac_str)
    end
    consume out
