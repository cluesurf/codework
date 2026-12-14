# 06. Expression evaluator

Parse and evaluate a supplied file of S-expression trees containing numbers, variables, lexical `let` bindings, arithmetic operators, builtin function calls, nested expressions, and invalid expressions.

## Command-line interface

```text
<program> <input_file>
```

## Input format

UTF-8 text file. Blank lines and lines whose first non-whitespace character is `#` are skipped. Every other line contains one S-expression:

- Number literal: optional `-`, digits, optional `.digits` (parsed as `f64`).
- Variable reference: `[A-Za-z_][A-Za-z0-9_]*`.
- Unary negation: `(neg <expr>)`.
- Binary arithmetic: `(+ <a> <b>)`, `(- <a> <b>)`, `(* <a> <b>)`, `(/ <a> <b>)`.
- Lexical binding: `(let <ident> <value_expr> <body_expr>)` where `<value_expr>` evaluates in the outer environment and `<body_expr>` evaluates with `<ident>` bound to that value (shadowing any outer binding).
- Builtin function call: `(call <name> <arg>...)` supporting:
  - `abs(x)` (1 arg)
  - `min(a, b)` (2 args)
  - `max(a, b)` (2 args)
  - `pow(a, b)` (2 args)
  - `clamp(x, lo, hi)` (3 args: `min(max(x, lo), hi)`)

## Structured errors

Programs must never crash on invalid inputs and must emit exact error tags:

- `syntax_error`: unbalanced parentheses, unexpected token, trailing tokens, empty list, malformed `let`, or unknown operator form.
- `unbound_variable`: identifier not found in the active lexical environment.
- `unknown_function`: function name in `(call ...)` not among the 5 builtins.
- `arity_mismatch`: wrong argument count for `neg`, `+`, `-`, `*`, `/`, or a builtin function.
- `division_by_zero`: divisor equals `0` or result is non-finite (`NaN` / `Infinity`).

## Required output

One line per expression line in input order:

- Valid: `ok <value>` formatted to 6 decimal places (`%.6f`, normalizing `-0.000000` to `0.000000`).
- Invalid: `error <kind>`.
