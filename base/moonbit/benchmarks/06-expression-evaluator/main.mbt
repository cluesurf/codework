priv enum BinOp {
  Add
  Sub
  Mul
  Div
}

priv enum Expr {
  Num(Double)
  Var(String)
  Neg(Expr)
  Bin(BinOp, Expr, Expr)
  Let(String, Expr, Expr)
  Call(String, Array[Expr])
}

fn format_fixed(value : Double, decimals : Int) -> String {
  let mut neg = value < 0.0
  let mag = if neg { -value } else { value }
  let mut scale : Int64 = 1L
  for i = 0; i < decimals; i = i + 1 {
    scale = scale * 10L
  }
  let int_f = mag.floor()
  let mut int_part = int_f.to_int64()
  let mut frac_part = ((mag - int_f) * scale.to_double() + 0.5).floor().to_int64()
  if frac_part >= scale {
    frac_part = frac_part - scale
    int_part = int_part + 1L
  }
  if int_part == 0L && frac_part == 0L {
    neg = false
  }
  let frac_raw = frac_part.to_string()
  let sb = StringBuilder::new()
  if neg {
    sb.write_char('-')
  }
  sb.write_string(int_part.to_string())
  sb.write_char('.')
  for i = frac_raw.length(); i < decimals; i = i + 1 {
    sb.write_char('0')
  }
  sb.write_string(frac_raw)
  sb.to_string()
}

fn is_finite(v : Double) -> Bool {
  v == v && v - v == 0.0
}

fn is_space_code(c : Int) -> Bool {
  c == 32 || c == 9 || c == 10 || c == 13 || c == 11 || c == 12
}

fn is_digit_code(c : Int) -> Bool {
  c >= 48 && c <= 57
}

fn is_alpha_code(c : Int) -> Bool {
  (c >= 65 && c <= 90) || (c >= 97 && c <= 122)
}

fn trim_ascii(text : String) -> String {
  let len = text.length()
  let mut start = 0
  while start < len && is_space_code(text.code_unit_at(start).to_int()) {
    start = start + 1
  }
  let mut stop = len
  while stop > start && is_space_code(text.code_unit_at(stop - 1).to_int()) {
    stop = stop - 1
  }
  let sb = StringBuilder::new()
  for i = start; i < stop; i = i + 1 {
    sb.write_char(text.code_unit_at(i).to_int().unsafe_to_char())
  }
  sb.to_string()
}

fn split_lines(text : String) -> Array[String] {
  let out : Array[String] = []
  let cur = StringBuilder::new()
  for i = 0; i < text.length(); i = i + 1 {
    let ch = text.code_unit_at(i).to_int()
    if ch == 10 {
      out.push(cur.to_string())
      cur.reset()
    } else if ch != 13 {
      cur.write_char(ch.unsafe_to_char())
    }
  }
  out.push(cur.to_string())
  out
}

fn tokenize(line : String) -> Array[String] {
  let tokens : Array[String] = []
  let len = line.length()
  let mut i = 0
  while i < len {
    let ch = line.code_unit_at(i).to_int()
    if is_space_code(ch) {
      i = i + 1
      continue
    }
    if ch == 40 {
      tokens.push("(")
      i = i + 1
      continue
    }
    if ch == 41 {
      tokens.push(")")
      i = i + 1
      continue
    }
    let sb = StringBuilder::new()
    while i < len {
      let c = line.code_unit_at(i).to_int()
      if is_space_code(c) || c == 40 || c == 41 {
        break
      }
      sb.write_char(c.unsafe_to_char())
      i = i + 1
    }
    tokens.push(sb.to_string())
  }
  tokens
}

fn is_ident(tok : String) -> Bool {
  let len = tok.length()
  if len == 0 {
    return false
  }
  let first = tok.code_unit_at(0).to_int()
  if !(is_alpha_code(first) || first == 95) {
    return false
  }
  for i = 1; i < len; i = i + 1 {
    let c = tok.code_unit_at(i).to_int()
    if !(is_alpha_code(c) || is_digit_code(c) || c == 95) {
      return false
    }
  }
  true
}

fn is_number(tok : String) -> Bool {
  let len = tok.length()
  if len == 0 {
    return false
  }
  let mut idx = 0
  if tok.code_unit_at(0).to_int() == 45 {
    idx = 1
  }
  if idx >= len {
    return false
  }
  let mut dot_pos = -1
  for i = idx; i < len; i = i + 1 {
    let c = tok.code_unit_at(i).to_int()
    if c == 46 {
      if dot_pos >= 0 {
        return false
      }
      dot_pos = i
    } else if !is_digit_code(c) {
      return false
    }
  }
  if dot_pos >= 0 && (dot_pos == idx || dot_pos == len - 1) {
    return false
  }
  true
}

priv struct Parser {
  tokens : Array[String]
  mut pos : Int
}

fn parse_expr(self : Parser) -> Result[Expr, String] {
  if self.pos >= self.tokens.length() {
    return Err("syntax_error")
  }
  let tok = self.tokens[self.pos]
  self.pos = self.pos + 1

  if tok == ")" {
    return Err("syntax_error")
  }
  if tok != "(" {
    if is_number(tok) {
      let val = @strconv.parse_double(tok) catch {
        _ => return Err("syntax_error")
      }
      return Ok(Num(val))
    }
    if is_ident(tok) {
      return Ok(Var(tok))
    }
    return Err("syntax_error")
  }

  if self.pos >= self.tokens.length() || self.tokens[self.pos] == ")" {
    return Err("syntax_error")
  }
  let head = self.tokens[self.pos]
  self.pos = self.pos + 1

  if head == "let" {
    if self.pos >= self.tokens.length() {
      return Err("syntax_error")
    }
    let name = self.tokens[self.pos]
    self.pos = self.pos + 1
    if !is_ident(name) {
      return Err("syntax_error")
    }
    let value = match parse_expr(self) {
      Ok(e) => e
      Err(tag) => return Err(tag)
    }
    let body = match parse_expr(self) {
      Ok(e) => e
      Err(tag) => return Err(tag)
    }
    if self.pos >= self.tokens.length() || self.tokens[self.pos] != ")" {
      return Err("syntax_error")
    }
    self.pos = self.pos + 1
    return Ok(Let(name, value, body))
  }

  if head == "call" {
    if self.pos >= self.tokens.length() {
      return Err("syntax_error")
    }
    let name = self.tokens[self.pos]
    self.pos = self.pos + 1
    if !is_ident(name) {
      return Err("syntax_error")
    }
    let args : Array[Expr] = []
    while self.pos < self.tokens.length() && self.tokens[self.pos] != ")" {
      match parse_expr(self) {
        Ok(e) => args.push(e)
        Err(tag) => return Err(tag)
      }
    }
    if self.pos >= self.tokens.length() || self.tokens[self.pos] != ")" {
      return Err("syntax_error")
    }
    self.pos = self.pos + 1
    return Ok(Call(name, args))
  }

  if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/" {
    let args : Array[Expr] = []
    while self.pos < self.tokens.length() && self.tokens[self.pos] != ")" {
      match parse_expr(self) {
        Ok(e) => args.push(e)
        Err(tag) => return Err(tag)
      }
    }
    if self.pos >= self.tokens.length() || self.tokens[self.pos] != ")" {
      return Err("syntax_error")
    }
    self.pos = self.pos + 1
    if head == "neg" {
      if args.length() != 1 {
        return Err("arity_mismatch")
      }
      return Ok(Neg(args[0]))
    }
    if args.length() != 2 {
      return Err("arity_mismatch")
    }
    let op = match head {
      "+" => Add
      "-" => Sub
      "*" => Mul
      _ => Div
    }
    return Ok(Bin(op, args[0], args[1]))
  }

  Err("syntax_error")
}

fn eval_expr(expr : Expr, env : Array[(String, Double)]) -> Result[Double, String] {
  match expr {
    Num(v) => Ok(v)
    Var(name) => {
      let mut i = env.length() - 1
      while i >= 0 {
        if env[i].0 == name {
          return Ok(env[i].1)
        }
        i = i - 1
      }
      Err("unbound_variable")
    }
    Neg(inner) =>
      match eval_expr(inner, env) {
        Ok(v) => {
          let out = -v
          if !is_finite(out) { Err("division_by_zero") } else { Ok(out) }
        }
        Err(tag) => Err(tag)
      }
    Bin(op, left, right) => {
      let l = match eval_expr(left, env) {
        Ok(v) => v
        Err(tag) => return Err(tag)
      }
      let r = match eval_expr(right, env) {
        Ok(v) => v
        Err(tag) => return Err(tag)
      }
      let out = match op {
        Add => l + r
        Sub => l - r
        Mul => l * r
        Div => {
          if r == 0.0 {
            return Err("division_by_zero")
          }
          l / r
        }
      }
      if !is_finite(out) { Err("division_by_zero") } else { Ok(out) }
    }
    Let(name, value, body) => {
      let v = match eval_expr(value, env) {
        Ok(val) => val
        Err(tag) => return Err(tag)
      }
      env.push((name, v))
      let res = eval_expr(body, env)
      let _ = env.pop()
      res
    }
    Call(name, args) => {
      let expected = match name {
        "abs" => 1
        "min" | "max" | "pow" => 2
        "clamp" => 3
        _ => return Err("unknown_function")
      }
      if args.length() != expected {
        return Err("arity_mismatch")
      }
      let vals : Array[Double] = []
      for i = 0; i < args.length(); i = i + 1 {
        match eval_expr(args[i], env) {
          Ok(v) => vals.push(v)
          Err(tag) => return Err(tag)
        }
      }
      let out = match name {
        "abs" => if vals[0] < 0.0 { -vals[0] } else { vals[0] }
        "min" => if vals[0] < vals[1] { vals[0] } else { vals[1] }
        "max" => if vals[0] > vals[1] { vals[0] } else { vals[1] }
        "pow" => @math.pow(vals[0], vals[1])
        _ => {
          let lo = if vals[0] < vals[1] { vals[1] } else { vals[0] }
          if lo > vals[2] { vals[2] } else { lo }
        }
      }
      if !is_finite(out) { Err("division_by_zero") } else { Ok(out) }
    }
  }
}

fn main {
  let args = @env.args()
  if args.length() < 2 {
    abort("Usage: program <input_file>")
  }

  let file_path = args[1]
  let content = @fs.read_file_to_string(path=file_path) catch {
    err => abort("Failed to read \{file_path}: \{err}")
  }

  let lines = split_lines(content)
  let out = StringBuilder::new()
  let env : Array[(String, Double)] = []

  for i = 0; i < lines.length(); i = i + 1 {
    let line = trim_ascii(lines[i])
    if line.length() == 0 || line.code_unit_at(0).to_int() == 35 {
      continue
    }
    let parser : Parser = { tokens: tokenize(line), pos: 0 }
    match parse_expr(parser) {
      Err(tag) => out.write_string("error \{tag}\n")
      Ok(expr) =>
        if parser.pos != parser.tokens.length() {
          out.write_string("error syntax_error\n")
        } else {
          env.clear()
          match eval_expr(expr, env) {
            Ok(val) => {
              let abs_val = if val < 0.0 { -val } else { val }
              let normalized = if abs_val < 1.0e-12 { 0.0 } else { val }
              out.write_string("ok \{format_fixed(normalized, 6)}\n")
            }
            Err(tag) => out.write_string("error \{tag}\n")
          }
        }
    }
  }

  let text = out.to_string()
  if text.length() > 0 {
    print(text)
  }
}
