import math


BUILTIN_ARITY = {
    "abs": 1,
    "min": 2,
    "max": 2,
    "pow": 2,
    "clamp": 3,
}


class EvalFailure(Exception):
    def __init__(self, code):
        self.code = code


def is_ident(token):
    if not token:
        return False
    first = ord(token[0])
    if not ((65 <= first <= 90) or (97 <= first <= 122) or first == 95):
        return False
    for i in range(1, len(token)):
        c = ord(token[i])
        if not ((65 <= c <= 90) or (97 <= c <= 122) or (48 <= c <= 57) or c == 95):
            return False
    return True


def is_digits(text):
    if not text:
        return False
    for ch in text:
        c = ord(ch)
        if c < 48 or c > 57:
            return False
    return True


def is_number_token(token):
    body = token[1:] if token.startswith("-") else token
    dot = body.find(".")
    if dot < 0:
        return is_digits(body)
    whole = body[:dot]
    frac = body[dot + 1 :]
    if "." in frac:
        return False
    return is_digits(whole) and is_digits(frac)


def tokenize(line):
    tokens = []
    index = 0
    length = len(line)
    while index < length:
        ch = line[index]
        if ch in (" ", "\t", "\r", "\n"):
            index += 1
            continue
        if ch == "(" or ch == ")":
            tokens.append(ch)
            index += 1
            continue
        end = index
        while end < length and line[end] not in (" ", "\t", "\r", "\n", "(", ")"):
            end += 1
        tokens.append(line[index:end])
        index = end
    return tokens


def parse_line(line):
    tokens = tokenize(line)
    state = [0]
    total = len(tokens)

    def parse_expr():
        pos = state[0]
        if pos >= total:
            raise EvalFailure("syntax_error")
        tok = tokens[pos]
        state[0] = pos + 1
        if tok == ")":
            raise EvalFailure("syntax_error")
        if tok != "(":
            if is_number_token(tok):
                return ("num", float(tok))
            if is_ident(tok):
                return ("var", tok)
            raise EvalFailure("syntax_error")

        if state[0] >= total or tokens[state[0]] == ")":
            raise EvalFailure("syntax_error")
        head = tokens[state[0]]
        state[0] += 1

        if head == "let":
            if state[0] >= total:
                raise EvalFailure("syntax_error")
            name = tokens[state[0]]
            state[0] += 1
            if not is_ident(name):
                raise EvalFailure("syntax_error")
            val_expr = parse_expr()
            body_expr = parse_expr()
            if state[0] >= total or tokens[state[0]] != ")":
                raise EvalFailure("syntax_error")
            state[0] += 1
            return ("let", name, val_expr, body_expr)

        if head == "call":
            if state[0] >= total:
                raise EvalFailure("syntax_error")
            name = tokens[state[0]]
            state[0] += 1
            if not is_ident(name):
                raise EvalFailure("syntax_error")
            args = []
            while state[0] < total and tokens[state[0]] != ")":
                args.append(parse_expr())
            if state[0] >= total or tokens[state[0]] != ")":
                raise EvalFailure("syntax_error")
            state[0] += 1
            return ("call", name, args)

        if head in ("neg", "+", "-", "*", "/"):
            args = []
            while state[0] < total and tokens[state[0]] != ")":
                args.append(parse_expr())
            if state[0] >= total or tokens[state[0]] != ")":
                raise EvalFailure("syntax_error")
            state[0] += 1
            if head == "neg":
                if len(args) != 1:
                    raise EvalFailure("arity_mismatch")
                return ("neg", args[0])
            if len(args) != 2:
                raise EvalFailure("arity_mismatch")
            return ("bin", head, args[0], args[1])

        raise EvalFailure("syntax_error")

    expr = parse_expr()
    if state[0] != total:
        raise EvalFailure("syntax_error")
    return expr


def evaluate(expr, env):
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
        op = expr[1]
        left = evaluate(expr[2], env)
        right = evaluate(expr[3], env)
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
        if math.isnan(out) or math.isinf(out):
            raise EvalFailure("division_by_zero")
        return out
    if kind == "let":
        val = evaluate(expr[2], env)
        child_env = env.copy()
        child_env[expr[1]] = val
        return evaluate(expr[3], child_env)
    if kind == "call":
        name = expr[1]
        args = expr[2]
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
                out = vals[0] if vals[0] < vals[1] else vals[1]
            elif name == "max":
                out = vals[0] if vals[0] > vals[1] else vals[1]
            elif name == "pow":
                out = math.pow(vals[0], vals[1])
            else:
                hi = vals[0] if vals[0] > vals[1] else vals[1]
                out = hi if hi < vals[2] else vals[2]
        except Exception:
            raise EvalFailure("division_by_zero")
        if math.isnan(out) or math.isinf(out):
            raise EvalFailure("division_by_zero")
        return out
    raise EvalFailure("syntax_error")


def evaluate_lines(content):
    lines = []
    for raw_line in content.split("\n"):
        line = raw_line.strip()
        if not line or line.startswith("#"):
            continue
        try:
            val = evaluate(parse_line(line), {})
            if abs(val) < 1e-12:
                val = 0.0
            formatted = "%.6f" % val
            if formatted == "-0.000000":
                formatted = "0.000000"
            lines.append("ok " + formatted)
        except EvalFailure as err:
            lines.append("error " + err.code)
        except Exception:
            lines.append("error syntax_error")
    return lines
