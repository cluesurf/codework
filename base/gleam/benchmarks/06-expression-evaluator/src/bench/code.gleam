import gleam/bit_array
import gleam/dict.{type Dict}
import gleam/float
import gleam/int
import gleam/list
import gleam/result

type BinaryOp {
  Add
  Sub
  Mul
  Div
}

type Expr {
  Number(Float)
  Variable(String)
  Negate(Expr)
  Binary(op: BinaryOp, left: Expr, right: Expr)
  Let(name: String, value: Expr, body: Expr)
  Call(name: String, args: List(Expr))
}

pub type EvalError {
  SyntaxError
  UnboundVariable
  UnknownFunction
  ArityMismatch
  DivisionByZero
}

@external(erlang, "erlang", "list_to_binary")
fn bytes_to_string(bytes: List(Int)) -> String

@external(erlang, "codework_math_ffi", "add")
fn safe_add(left: Float, right: Float) -> Result(Float, Nil)

@external(erlang, "codework_math_ffi", "subtract")
fn safe_subtract(left: Float, right: Float) -> Result(Float, Nil)

@external(erlang, "codework_math_ffi", "multiply")
fn safe_multiply(left: Float, right: Float) -> Result(Float, Nil)

@external(erlang, "codework_math_ffi", "divide")
fn safe_divide(left: Float, right: Float) -> Result(Float, Nil)

@external(erlang, "codework_math_ffi", "power")
fn safe_power(base: Float, exponent: Float) -> Result(Float, Nil)

@external(erlang, "codework_math_ffi", "int_to_float")
fn safe_int_to_float(value: Int) -> Result(Float, Nil)

fn map_math_error(res: Result(Float, Nil), err: EvalError) -> Result(Float, EvalError) {
  case res {
    Ok(value) -> Ok(value)
    Error(_) -> Error(err)
  }
}

fn is_whitespace(byte: Int) -> Bool {
  byte == 32
  || byte == 9
  || byte == 10
  || byte == 13
  || byte == 11
  || byte == 12
}

fn is_alpha_or_underscore(byte: Int) -> Bool {
  { byte >= 65 && byte <= 90 }
  || { byte >= 97 && byte <= 122 }
  || byte == 95
}

fn is_digit(byte: Int) -> Bool {
  byte >= 48 && byte <= 57
}

fn tokenize_bytes(
  bytes: BitArray,
  current: List(Int),
  acc: List(String),
) -> List(String) {
  case bytes {
    <<byte, rest:bytes>> ->
      case is_whitespace(byte) {
        True ->
          case current {
            [] -> tokenize_bytes(rest, [], acc)
            _ ->
              tokenize_bytes(rest, [], [
                bytes_to_string(list.reverse(current)),
                ..acc
              ])
          }
        False ->
          case byte == 40 || byte == 41 {
            True -> {
              let paren = case byte == 40 {
                True -> "("
                False -> ")"
              }
              case current {
                [] -> tokenize_bytes(rest, [], [paren, ..acc])
                _ ->
                  tokenize_bytes(rest, [], [
                    paren,
                    bytes_to_string(list.reverse(current)),
                    ..acc
                  ])
              }
            }
            False -> tokenize_bytes(rest, [byte, ..current], acc)
          }
      }
    _ ->
      case current {
        [] -> list.reverse(acc)
        _ -> list.reverse([bytes_to_string(list.reverse(current)), ..acc])
      }
  }
}

fn is_ident_rest(bytes: BitArray) -> Bool {
  case bytes {
    <<byte, rest:bytes>> ->
      case is_alpha_or_underscore(byte) || is_digit(byte) {
        True -> is_ident_rest(rest)
        False -> False
      }
    <<>> -> True
    _ -> False
  }
}

fn is_identifier(token: String) -> Bool {
  case bit_array.from_string(token) {
    <<first, rest:bytes>> ->
      is_alpha_or_underscore(first) && is_ident_rest(rest)
    _ -> False
  }
}

fn check_frac_digits(bytes: BitArray, seen_digit: Bool) -> Bool {
  case bytes {
    <<byte, rest:bytes>> ->
      case is_digit(byte) {
        True -> check_frac_digits(rest, True)
        False -> False
      }
    <<>> -> seen_digit
    _ -> False
  }
}

fn check_int_digits(bytes: BitArray, seen_digit: Bool) -> Bool {
  case bytes {
    <<byte, rest:bytes>> ->
      case is_digit(byte) {
        True -> check_int_digits(rest, True)
        False ->
          case byte == 46 && seen_digit {
            True -> check_frac_digits(rest, False)
            False -> False
          }
      }
    <<>> -> seen_digit
    _ -> False
  }
}

fn is_number_literal(token: String) -> Bool {
  case bit_array.from_string(token) {
    <<45, rest:bytes>> -> check_int_digits(rest, False)
    bytes -> check_int_digits(bytes, False)
  }
}

fn parse_number(token: String) -> Result(Float, EvalError) {
  case float.parse(token) {
    Ok(value) -> Ok(value)
    Error(_) ->
      case int.parse(token) {
        Ok(value) -> map_math_error(safe_int_to_float(value), SyntaxError)
        Error(_) -> Error(SyntaxError)
      }
  }
}

fn parse_arg_list(
  tokens: List(String),
  acc: List(Expr),
) -> Result(#(List(Expr), List(String)), EvalError) {
  case tokens {
    [] -> Error(SyntaxError)
    [")", ..rest] -> Ok(#(list.reverse(acc), rest))
    _ -> {
      use #(arg, after_arg) <- result.try(parse_expr(tokens))
      parse_arg_list(after_arg, [arg, ..acc])
    }
  }
}

fn parse_expr(tokens: List(String)) -> Result(#(Expr, List(String)), EvalError) {
  case tokens {
    [] -> Error(SyntaxError)
    [")", ..] -> Error(SyntaxError)
    ["(", ..rest] -> parse_list_expr(rest)
    [atom, ..rest] ->
      case is_number_literal(atom) {
        True -> {
          use value <- result.try(parse_number(atom))
          Ok(#(Number(value), rest))
        }
        False ->
          case is_identifier(atom) {
            True -> Ok(#(Variable(atom), rest))
            False -> Error(SyntaxError)
          }
      }
  }
}

fn parse_list_expr(
  tokens: List(String),
) -> Result(#(Expr, List(String)), EvalError) {
  case tokens {
    [] -> Error(SyntaxError)
    [")", ..] -> Error(SyntaxError)
    ["let", name, ..after_name] ->
      case is_identifier(name) {
        False -> Error(SyntaxError)
        True -> {
          use #(value_expr, after_value) <- result.try(parse_expr(after_name))
          use #(body_expr, after_body) <- result.try(parse_expr(after_value))
          case after_body {
            [")", ..rest] -> Ok(#(Let(name, value_expr, body_expr), rest))
            _ -> Error(SyntaxError)
          }
        }
      }
    ["let", ..] -> Error(SyntaxError)
    ["call", name, ..after_name] ->
      case is_identifier(name) {
        False -> Error(SyntaxError)
        True -> {
          use #(args, rest) <- result.try(parse_arg_list(after_name, []))
          Ok(#(Call(name, args), rest))
        }
      }
    ["call", ..] -> Error(SyntaxError)
    ["neg", ..after_head] -> {
      use #(args, rest) <- result.try(parse_arg_list(after_head, []))
      case args {
        [single] -> Ok(#(Negate(single), rest))
        _ -> Error(ArityMismatch)
      }
    }
    [op_tok, ..after_head]
      if op_tok == "+" || op_tok == "-" || op_tok == "*" || op_tok == "/"
    -> {
      use #(args, rest) <- result.try(parse_arg_list(after_head, []))
      let op = case op_tok {
        "+" -> Add
        "-" -> Sub
        "*" -> Mul
        _ -> Div
      }
      case args {
        [left, right] -> Ok(#(Binary(op, left, right), rest))
        _ -> Error(ArityMismatch)
      }
    }
    _ -> Error(SyntaxError)
  }
}

fn parse_line(line: String) -> Result(Expr, EvalError) {
  let tokens = tokenize_bytes(bit_array.from_string(line), [], [])
  use #(expr, remaining) <- result.try(parse_expr(tokens))
  case remaining {
    [] -> Ok(expr)
    _ -> Error(SyntaxError)
  }
}

fn eval_list(
  exprs: List(Expr),
  env: Dict(String, Float),
  acc: List(Float),
) -> Result(List(Float), EvalError) {
  case exprs {
    [] -> Ok(list.reverse(acc))
    [head, ..tail] -> {
      use value <- result.try(eval_expr(head, env))
      eval_list(tail, env, [value, ..acc])
    }
  }
}

fn builtin_arity(name: String) -> Result(Int, EvalError) {
  case name {
    "abs" -> Ok(1)
    "min" | "max" | "pow" -> Ok(2)
    "clamp" -> Ok(3)
    _ -> Error(UnknownFunction)
  }
}

fn eval_expr(expr: Expr, env: Dict(String, Float)) -> Result(Float, EvalError) {
  case expr {
    Number(value) -> Ok(value)
    Variable(name) ->
      case dict.get(env, name) {
        Ok(value) -> Ok(value)
        Error(_) -> Error(UnboundVariable)
      }
    Negate(inner) -> {
      use value <- result.try(eval_expr(inner, env))
      map_math_error(safe_subtract(0.0, value), DivisionByZero)
    }
    Binary(op, left_expr, right_expr) -> {
      use left <- result.try(eval_expr(left_expr, env))
      use right <- result.try(eval_expr(right_expr, env))
      let outcome = case op {
        Add -> safe_add(left, right)
        Sub -> safe_subtract(left, right)
        Mul -> safe_multiply(left, right)
        Div -> safe_divide(left, right)
      }
      map_math_error(outcome, DivisionByZero)
    }
    Let(name, value_expr, body_expr) -> {
      use value <- result.try(eval_expr(value_expr, env))
      let child_env = dict.insert(env, name, value)
      eval_expr(body_expr, child_env)
    }
    Call(name, args) -> {
      use expected_arity <- result.try(builtin_arity(name))
      case list.length(args) == expected_arity {
        False -> Error(ArityMismatch)
        True -> {
          use values <- result.try(eval_list(args, env, []))
          case name, values {
            "abs", [x] -> Ok(float.absolute_value(x))
            "min", [a, b] -> Ok(float.min(a, b))
            "max", [a, b] -> Ok(float.max(a, b))
            "pow", [a, b] -> map_math_error(safe_power(a, b), DivisionByZero)
            "clamp", [x, lo, hi] -> Ok(float.min(float.max(x, lo), hi))
            _, _ -> Error(ArityMismatch)
          }
        }
      }
    }
  }
}

pub fn evaluate_line(line: String) -> Result(Float, EvalError) {
  use expr <- result.try(parse_line(line))
  eval_expr(expr, dict.new())
}

pub fn error_tag(err: EvalError) -> String {
  case err {
    SyntaxError -> "syntax_error"
    UnboundVariable -> "unbound_variable"
    UnknownFunction -> "unknown_function"
    ArityMismatch -> "arity_mismatch"
    DivisionByZero -> "division_by_zero"
  }
}
