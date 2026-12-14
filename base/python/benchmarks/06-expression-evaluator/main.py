import math
import re
import sys
from typing import Any

IDENT_RE = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")
NUMBER_RE = re.compile(r"-?\d+(?:\.\d+)?")
BUILTIN_ARITY = {
    "abs": 1,
    "min": 2,
    "max": 2,
    "pow": 2,
    "clamp": 3,
}


class EvalFailure(Exception):
    def __init__(self, code: str) -> None:
        super().__init__(code)
        self.code = code


def tokenize(line: str) -> list[str]:
    tokens: list[str] = []
    index = 0
    length = len(line)
    while index < length:
        ch = line[index]
        if ch.isspace():
            index += 1
            continue
        if ch == "(" or ch == ")":
            tokens.append(ch)
            index += 1
            continue
        end = index
        while end < length and not line[end].isspace() and line[end] != "(" and line[end] != ")":
            end += 1
        tokens.append(line[index:end])
        index = end
    return tokens


def parse_line(line: str) -> tuple[Any, ...]:
    tokens = tokenize(line)
    pos = 0
    total = len(tokens)

    def parse_expr() -> tuple[Any, ...]:
        nonlocal pos
        if pos >= total:
            raise EvalFailure("syntax_error")
        tok = tokens[pos]
        pos += 1
        if tok == ")":
            raise EvalFailure("syntax_error")
        if tok != "(":
            if NUMBER_RE.fullmatch(tok):
                return ("num", float(tok))
            if IDENT_RE.fullmatch(tok):
                return ("var", tok)
            raise EvalFailure("syntax_error")

        if pos >= total or tokens[pos] == ")":
            raise EvalFailure("syntax_error")
        head = tokens[pos]
        pos += 1

        if head == "let":
            if pos >= total:
                raise EvalFailure("syntax_error")
            name = tokens[pos]
            pos += 1
            if not IDENT_RE.fullmatch(name):
                raise EvalFailure("syntax_error")
            val_expr = parse_expr()
            body_expr = parse_expr()
            if pos >= total or tokens[pos] != ")":
                raise EvalFailure("syntax_error")
            pos += 1
            return ("let", name, val_expr, body_expr)

        if head == "call":
            if pos >= total:
                raise EvalFailure("syntax_error")
            name = tokens[pos]
            pos += 1
            if not IDENT_RE.fullmatch(name):
                raise EvalFailure("syntax_error")
            args: list[tuple[Any, ...]] = []
            while pos < total and tokens[pos] != ")":
                args.append(parse_expr())
            if pos >= total or tokens[pos] != ")":
                raise EvalFailure("syntax_error")
            pos += 1
            return ("call", name, args)

        if head in ("neg", "+", "-", "*", "/"):
            args = []
            while pos < total and tokens[pos] != ")":
                args.append(parse_expr())
            if pos >= total or tokens[pos] != ")":
                raise EvalFailure("syntax_error")
            pos += 1
            if head == "neg":
                if len(args) != 1:
                    raise EvalFailure("arity_mismatch")
                return ("neg", args[0])
            if len(args) != 2:
                raise EvalFailure("arity_mismatch")
            return ("bin", head, args[0], args[1])

        raise EvalFailure("syntax_error")

    expr = parse_expr()
    if pos != total:
        raise EvalFailure("syntax_error")
    return expr


def evaluate(expr: tuple[Any, ...], env: dict[str, float]) -> float:
    kind = expr[0]
    if kind == "num":
        return expr[1]
    if kind == "var":
        name = expr[1]
        if name not in env:
            raise EvalFailure("unbound_variable")
        return env[name]
    if kind == "neg":
        return -evaluate(expr[1], env)
    if kind == "bin":
        op, left_expr, right_expr = expr[1], expr[2], expr[3]
        left = evaluate(left_expr, env)
        right = evaluate(right_expr, env)
        if op == "+":
            out = left + right
        elif op == "-":
            out = left - right
        elif op == "*":
            out = left * right
        else:
            if right == 0.0:
                raise EvalFailure("division_by_zero")
            out = left / right
        if not math.isfinite(out):
            raise EvalFailure("division_by_zero")
        return out
    if kind == "let":
        name, val_expr, body_expr = expr[1], expr[2], expr[3]
        val = evaluate(val_expr, env)
        child_env = env.copy()
        child_env[name] = val
        return evaluate(body_expr, child_env)
    if kind == "call":
        name, args = expr[1], expr[2]
        expected = BUILTIN_ARITY.get(name)
        if expected is None:
            raise EvalFailure("unknown_function")
        if len(args) != expected:
            raise EvalFailure("arity_mismatch")
        vals = [evaluate(arg, env) for arg in args]
        try:
            if name == "abs":
                out = abs(vals[0])
            elif name == "min":
                out = min(vals[0], vals[1])
            elif name == "max":
                out = max(vals[0], vals[1])
            elif name == "pow":
                out = math.pow(vals[0], vals[1])
            else:
                out = min(max(vals[0], vals[1]), vals[2])
        except (ValueError, OverflowError, ZeroDivisionError):
            raise EvalFailure("division_by_zero")
        if not math.isfinite(out):
            raise EvalFailure("division_by_zero")
        return out
    raise EvalFailure("syntax_error")


def main() -> None:
    if len(sys.argv) < 2:
        sys.stderr.write("Usage: main.py <input_file>\n")
        sys.exit(1)

    with open(sys.argv[1], "r", encoding="utf-8") as handle:
        raw_lines = handle.read().splitlines()

    output: list[str] = []
    for raw in raw_lines:
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        try:
            val = evaluate(parse_line(line), {})
            normalized = 0.0 if abs(val) < 1e-12 else val
            output.append(f"ok {normalized:.6f}")
        except EvalFailure as err:
            output.append(f"error {err.code}")
        except Exception:
            output.append("error syntax_error")

    sys.stdout.write("\n".join(output) + ("\n" if output else ""))


if __name__ == "__main__":
    main()
