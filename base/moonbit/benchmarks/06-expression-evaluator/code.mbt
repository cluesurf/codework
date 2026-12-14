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

pub fn trim_ascii(text : String) -> String {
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

fn parse_double_opt(s : String) -> Double? {
  let len = s.length()
  if len == 0 {
    return None
  }
  let mut i = 0
  let mut neg = false
  let first = s.code_unit_at(0).to_int()
  if first == 45 {
    neg = true
    i = 1
  } else if first == 43 {
    i = 1
  }
  if i >= len {
    return None
  }
  let mut int_part = 0.0
  let mut digits = 0
  while i < len {
    let c = s.code_unit_at(i).to_int()
    if c >= 48 && c <= 57 {
      int_part = int_part * 10.0 + (c - 48).to_double()
      digits = digits + 1
      i = i + 1
    } else {
      break
    }
  }
  let mut frac_part = 0.0
  let mut frac_scale = 1.0
  if i < len && s.code_unit_at(i).to_int() == 46 {
    i = i + 1
    while i < len {
      let c = s.code_unit_at(i).to_int()
      if c >= 48 && c <= 57 {
        frac_part = frac_part * 10.0 + (c - 48).to_double()
        frac_scale = frac_scale * 10.0
        digits = digits + 1
        i = i + 1
      } else {
        break
      }
    }
  }
  if digits == 0 || i != len {
    return None
  }
  let val = int_part + frac_part / frac_scale
  Some(if neg { -val } else { val })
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
      match parse_double_opt(tok) {
        Some(val) => return Ok(Num(val))
        None => return Err("syntax_error")
      }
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

pub fn eval_line(line : String, env : Array[(String, Double)]) -> Result[Double, String] {
  let parser : Parser = { tokens: tokenize(line), pos: 0 }
  match parse_expr(parser) {
    Err(tag) => Err(tag)
    Ok(expr) =>
      if parser.pos != parser.tokens.length() {
        Err("syntax_error")
      } else {
        env.clear()
        match eval_expr(expr, env) {
          Ok(val) => {
            let abs_val = if val < 0.0 { -val } else { val }
            let normalized = if abs_val < 1.0e-12 { 0.0 } else { val }
            Ok(normalized)
          }
          Err(tag) => Err(tag)
        }
      }
  }
}
