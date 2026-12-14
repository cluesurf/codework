import gleam/bit_array
import gleam/dict.{type Dict}
import gleam/float
import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string

type Charlist
type ErlangTerm

type FloatFormatOption {
  Decimals(Int)
}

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

type EvalError {
  SyntaxError
  UnboundVariable
  UnknownFunction
  ArityMismatch
  DivisionByZero
}

@external(erlang, "init", "get_plain_arguments")
fn raw_args() -> List(Charlist)

@external(erlang, "unicode", "characters_to_binary")
fn charlist_to_string(chars: Charlist) -> String

@external(erlang, "file", "read_file")
fn read_file_bytes(path: String) -> Result(BitArray, ErlangTerm)

@external(erlang, "erlang", "list_to_binary")
fn bytes_to_string(bytes: List(Int)) -> String

@external(erlang, "erlang", "float_to_binary")
fn format_float_raw(value: Float, options: List(FloatFormatOption)) -> String

@external(erlang, "erlang", "halt")
fn halt(code: Int) -> Nil

fn cli_args() -> List(String) {
  list.map(raw_args(), charlist_to_string)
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
        Ok(value) -> Ok(int.to_float(value))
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
      Ok(0.0 -. value)
    }
    Binary(op, left_expr, right_expr) -> {
      use left <- result.try(eval_expr(left_expr, env))
      use right <- result.try(eval_expr(right_expr, env))
      case op {
        Add -> Ok(left +. right)
        Sub -> Ok(left -. right)
        Mul -> Ok(left *. right)
        Div ->
          case right == 0.0 {
            True -> Error(DivisionByZero)
            False -> Ok(left /. right)
          }
      }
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
            "pow", [a, b] ->
              case float.power(a, b) {
                Ok(result_value) -> Ok(result_value)
                Error(_) -> Error(DivisionByZero)
              }
            "clamp", [x, lo, hi] -> Ok(float.min(float.max(x, lo), hi))
            _, _ -> Error(ArityMismatch)
          }
        }
      }
    }
  }
}

fn error_tag(err: EvalError) -> String {
  case err {
    SyntaxError -> "syntax_error"
    UnboundVariable -> "unbound_variable"
    UnknownFunction -> "unknown_function"
    ArityMismatch -> "arity_mismatch"
    DivisionByZero -> "division_by_zero"
  }
}

fn format_fixed6(value: Float) -> String {
  let normalized = case float.absolute_value(value) <. 1.0e-12 {
    True -> 0.0
    False -> value
  }
  format_float_raw(normalized, [Decimals(6)])
}

pub fn main() -> Nil {
  case cli_args() {
    [file_path, ..] ->
      case read_file_bytes(file_path) {
        Ok(bytes) ->
          case bit_array.to_string(bytes) {
            Ok(text) -> {
              let lines = string.split(text, "\n")
              list.each(lines, fn(raw) {
                let line = string.trim(raw)
                case string.is_empty(line) || string.starts_with(line, "#") {
                  True -> Nil
                  False ->
                    case parse_line(line) {
                      Ok(expr) ->
                        case eval_expr(expr, dict.new()) {
                          Ok(value) -> io.println("ok " <> format_fixed6(value))
                          Error(err) -> io.println("error " <> error_tag(err))
                        }
                      Error(err) -> io.println("error " <> error_tag(err))
                    }
                }
              })
            }
            Error(_) -> {
              io.println_error("Input file is not valid UTF-8: " <> file_path)
              halt(1)
            }
          }
        Error(_) -> {
          io.println_error("Failed to read file: " <> file_path)
          halt(1)
        }
      }
    [] -> {
      io.println_error("Usage: main <input_file>")
      halt(1)
    }
  }
}
