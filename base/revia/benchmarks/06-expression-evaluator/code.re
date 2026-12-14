re 0.1 compact
// Authored from upstream Revia documentation awaiting maintainer execution verification.
// Recursive-descent S-expression parser and lexical-scope evaluator with explicit ok/err results.

unit @expression_evaluator

type @Binding = record {
  name: text.utf8,
  value: float64
}

type @EvalOutcome = union {
  ok { value: float64, next_position: int },
  err { tag: text.utf8 }
}

fn @is_space(%b: int) -> bool {
  return %b == 32 || %b == 9 || %b == 10 || %b == 13
}

fn @is_digit(%b: int) -> bool {
  return %b >= 48 && %b <= 57
}

fn @is_ident_start(%b: int) -> bool {
  return (%b >= 65 && %b <= 90) || (%b >= 97 && %b <= 122) || %b == 95
}

fn @is_identifier(%token: text.utf8) -> bool {
  %raw = text.to_bytes(%token)
  %n = bytes.length(%raw)
  if %n == 0 || !@is_ident_start(bytes.at(%raw, 0)) {
    return false
  }
  %i = 1
  loop while %i < %n {
    %b = bytes.at(%raw, %i)
    if !@is_ident_start(%b) && !@is_digit(%b) {
      return false
    }
    %i = %i + 1
  }
  return true
}

fn @is_number(%token: text.utf8) -> bool {
  %raw = text.to_bytes(%token)
  %n = bytes.length(%raw)
  if %n == 0 { return false }
  %i = if bytes.at(%raw, 0) == 45 { 1 } else { 0 }
  if %i >= %n { return false }
  %saw_dot = false
  %int_digits = 0
  %frac_digits = 0
  loop while %i < %n {
    %b = bytes.at(%raw, %i)
    if %b == 46 {
      if %saw_dot { return false }
      %saw_dot = true
    } else if @is_digit(%b) {
      if %saw_dot { %frac_digits = %frac_digits + 1 }
      else { %int_digits = %int_digits + 1 }
    } else {
      return false
    }
    %i = %i + 1
  }
  return %int_digits > 0 && (!%saw_dot || %frac_digits > 0)
}

fn @tokenize(%line: text.utf8) -> list<text.utf8> {
  %raw = text.to_bytes(%line)
  %n = bytes.length(%raw)
  %tokens = list.empty()
  %i = 0
  loop while %i < %n {
    loop while %i < %n && @is_space(bytes.at(%raw, %i)) { %i = %i + 1 }
    if %i >= %n { break }
    %b = bytes.at(%raw, %i)
    if %b == 40 || %b == 41 {
      %tokens = list.push(%tokens, text.from_ascii(bytes.slice(%raw, %i, %i + 1)))
      %i = %i + 1
    } else {
      %start = %i
      loop while %i < %n && !@is_space(bytes.at(%raw, %i)) && bytes.at(%raw, %i) != 40 && bytes.at(%raw, %i) != 41 {
        %i = %i + 1
      }
      %tokens = list.push(%tokens, text.from_ascii(bytes.slice(%raw, %start, %i)))
    }
  }
  return %tokens
}

fn @lookup(%environment: list<@Binding>, %name: text.utf8) -> result<float64, text.utf8> {
  %idx = list.length(%environment) - 1
  loop while %idx >= 0 {
    %entry = list.get(%environment, %idx)
    if %entry.name == %name {
      return ok(%entry.value)
    }
    %idx = %idx - 1
  }
  return err("unbound_variable")
}

fn @eval_at(%tokens: list<text.utf8>, %position: int, %environment: list<@Binding>) -> @EvalOutcome {
  %token_count = list.length(%tokens)
  if %position >= %token_count {
    return @EvalOutcome.err { tag: "syntax_error" }
  }
  %tok = list.get(%tokens, %position)
  %pos = %position + 1

  if %tok == ")" {
    return @EvalOutcome.err { tag: "syntax_error" }
  }
  if %tok != "(" {
    if @is_number(%tok) {
      return match float64.parse(%tok) {
        ok(%v) => @EvalOutcome.ok { value: %v, next_position: %pos }
        err(_) => @EvalOutcome.err { tag: "syntax_error" }
      }
    }
    if @is_identifier(%tok) {
      return match @lookup(%environment, %tok) {
        ok(%v) => @EvalOutcome.ok { value: %v, next_position: %pos }
        err(%tag) => @EvalOutcome.err { tag: %tag }
      }
    }
    return @EvalOutcome.err { tag: "syntax_error" }
  }

  if %pos >= %token_count || list.get(%tokens, %pos) == ")" {
    return @EvalOutcome.err { tag: "syntax_error" }
  }
  %head = list.get(%tokens, %pos)
  %pos = %pos + 1

  if %head == "let" {
    if %pos >= %token_count {
      return @EvalOutcome.err { tag: "syntax_error" }
    }
    %name = list.get(%tokens, %pos)
    %pos = %pos + 1
    if !@is_identifier(%name) {
      return @EvalOutcome.err { tag: "syntax_error" }
    }
    %bound = @eval_at(%tokens, %pos, %environment)
    return match %bound {
      err(%e) => @EvalOutcome.err { tag: %e.tag }
      ok(%b) => {
        %extended = list.push(%environment, @Binding { name: %name, value: %b.value })
        %body = @eval_at(%tokens, %b.next_position, %extended)
        match %body {
          err(%e2) => @EvalOutcome.err { tag: %e2.tag }
          ok(%r) => {
            if %r.next_position >= %token_count || list.get(%tokens, %r.next_position) != ")" {
              @EvalOutcome.err { tag: "syntax_error" }
            } else {
              @EvalOutcome.ok { value: %r.value, next_position: %r.next_position + 1 }
            }
          }
        }
      }
    }
  }

  if %head == "call" {
    if %pos >= %token_count {
      return @EvalOutcome.err { tag: "syntax_error" }
    }
    %fn_name = list.get(%tokens, %pos)
    %pos = %pos + 1
    if !@is_identifier(%fn_name) {
      return @EvalOutcome.err { tag: "syntax_error" }
    }
    %values = list.empty()
    loop while %pos < %token_count && list.get(%tokens, %pos) != ")" {
      %step = @eval_at(%tokens, %pos, %environment)
      match %step {
        err(%e) => return @EvalOutcome.err { tag: %e.tag }
        ok(%v) => {
          %values = list.push(%values, %v.value)
          %pos = %v.next_position
        }
      }
    }
    if %pos >= %token_count || list.get(%tokens, %pos) != ")" {
      return @EvalOutcome.err { tag: "syntax_error" }
    }
    %pos = %pos + 1

    %expected = if %fn_name == "abs" { 1 }
      else if %fn_name == "min" || %fn_name == "max" || %fn_name == "pow" { 2 }
      else if %fn_name == "clamp" { 3 }
      else { -1 }

    if %expected < 0 { return @EvalOutcome.err { tag: "unknown_function" } }
    if list.length(%values) != %expected { return @EvalOutcome.err { tag: "arity_mismatch" } }

    %out = if %fn_name == "abs" { math.abs(list.get(%values, 0)) }
      else if %fn_name == "min" { math.min(list.get(%values, 0), list.get(%values, 1)) }
      else if %fn_name == "max" { math.max(list.get(%values, 0), list.get(%values, 1)) }
      else if %fn_name == "pow" { math.pow(list.get(%values, 0), list.get(%values, 1)) }
      else { math.min(math.max(list.get(%values, 0), list.get(%values, 1)), list.get(%values, 2)) }

    if !float64.is_finite(%out) { return @EvalOutcome.err { tag: "division_by_zero" } }
    return @EvalOutcome.ok { value: %out, next_position: %pos }
  }

  if %head == "neg" || %head == "+" || %head == "-" || %head == "*" || %head == "/" {
    %values = list.empty()
    loop while %pos < %token_count && list.get(%tokens, %pos) != ")" {
      %step = @eval_at(%tokens, %pos, %environment)
      match %step {
        err(%e) => return @EvalOutcome.err { tag: %e.tag }
        ok(%v) => {
          %values = list.push(%values, %v.value)
          %pos = %v.next_position
        }
      }
    }
    if %pos >= %token_count || list.get(%tokens, %pos) != ")" {
      return @EvalOutcome.err { tag: "syntax_error" }
    }
    %pos = %pos + 1

    if %head == "neg" {
      if list.length(%values) != 1 { return @EvalOutcome.err { tag: "arity_mismatch" } }
      %neg_v = 0.0 - list.get(%values, 0)
      if !float64.is_finite(%neg_v) { return @EvalOutcome.err { tag: "division_by_zero" } }
      return @EvalOutcome.ok { value: %neg_v, next_position: %pos }
    }
    if list.length(%values) != 2 { return @EvalOutcome.err { tag: "arity_mismatch" } }
    %l = list.get(%values, 0)
    %r = list.get(%values, 1)
    %out = if %head == "+" { %l + %r }
      else if %head == "-" { %l - %r }
      else if %head == "*" { %l * %r }
      else {
        if %r == 0.0 { return @EvalOutcome.err { tag: "division_by_zero" } }
        %l / %r
      }
    if !float64.is_finite(%out) { return @EvalOutcome.err { tag: "division_by_zero" } }
    return @EvalOutcome.ok { value: %out, next_position: %pos }
  }

  return @EvalOutcome.err { tag: "syntax_error" }
}

fn @evaluate_line(%line: text.utf8) -> result<float64, text.utf8> {
  %tokens = @tokenize(%line)
  %outcome = @eval_at(%tokens, 0, list.empty())
  return match %outcome {
    err(%e) => err(%e.tag)
    ok(%res) => {
      if %res.next_position != list.length(%tokens) {
        err("syntax_error")
      } else {
        ok(%res.value)
      }
    }
  }
}
