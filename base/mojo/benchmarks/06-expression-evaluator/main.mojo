from std.sys import argv
from std.collections import List
from std.math import floor


fn format_fixed(value: Float64, decimals: Int) -> String:
    var neg = value < 0.0
    var mag = -value if neg else value
    var scale = 1
    for _ in range(decimals):
        scale *= 10

    var int_part_f = floor(mag)
    var int_part = Int(int_part_f)
    var frac_part = Int(floor((mag - int_part_f) * Float64(scale) + 0.5))
    if frac_part >= scale:
        frac_part -= scale
        int_part += 1

    if int_part == 0 and frac_part == 0:
        neg = False

    var frac_str = String(frac_part)
    while len(frac_str) < decimals:
        frac_str = "0" + frac_str

    var prefix = "-" if neg else ""
    return prefix + String(int_part) + "." + frac_str


fn is_finite(v: Float64) -> Bool:
    return v == v and (v - v) == 0.0


fn is_space(b: UInt8) -> Bool:
    return b == 32 or b == 9 or b == 10 or b == 13 or b == 11 or b == 12


fn is_digit(b: UInt8) -> Bool:
    return b >= 48 and b <= 57


fn is_alpha(b: UInt8) -> Bool:
    return (b >= 65 and b <= 90) or (b >= 97 and b <= 122)


fn is_ident(tok: String) -> Bool:
    var bytes = tok.as_bytes()
    if len(bytes) == 0:
        return False
    var first = bytes[0]
    if not (is_alpha(first) or first == 95):
        return False
    for i in range(1, len(bytes)):
        var b = bytes[i]
        if not (is_alpha(b) or is_digit(b) or b == 95):
            return False
    return True


fn is_number(tok: String) -> Bool:
    var bytes = tok.as_bytes()
    var n = len(bytes)
    if n == 0:
        return False
    var idx = 0
    if bytes[0] == 45:
        idx = 1
    if idx >= n:
        return False
    var dot_pos = -1
    for i in range(idx, n):
        if bytes[i] == 46:
            if dot_pos >= 0:
                return False
            dot_pos = i
        elif not is_digit(bytes[i]):
            return False
    if dot_pos >= 0:
        if dot_pos == idx or dot_pos == n - 1:
            return False
    return True


fn tokenize(line: String) -> List[String]:
    var bytes = line.as_bytes()
    var n = len(bytes)
    var tokens = List[String]()
    var i = 0
    while i < n:
        var b = bytes[i]
        if is_space(b):
            i += 1
            continue
        if b == 40:
            tokens.append("(")
            i += 1
            continue
        if b == 41:
            tokens.append(")")
            i += 1
            continue
        var tok = String()
        while i < n and not is_space(bytes[i]) and bytes[i] != 40 and bytes[i] != 41:
            tok += chr(Int(bytes[i]))
            i += 1
        tokens.append(tok)
    return tokens^


@fieldwise_init
struct AstNode(Copyable, Movable):
    var kind: Int  # 0=num, 1=var, 2=neg, 3=bin, 4=let, 5=call
    var num_val: Float64
    var text: String
    var op: Int  # 0=+, 1=-, 2=*, 3=/
    var left: Int
    var right: Int
    var args: List[Int]


@fieldwise_init
struct ParseResult(Copyable, Movable):
    var node_idx: Int
    var err_tag: String


@fieldwise_init
struct EvalResult(Copyable, Movable):
    var ok: Bool
    var value: Float64
    var err_tag: String


@fieldwise_init
struct EnvBinding(Copyable, Movable):
    var name: String
    var value: Float64


struct Parser:
    var tokens: List[String]
    var pos: Int
    var nodes: List[AstNode]

    fn __init__(out self, var tokens: List[String]):
        self.tokens = tokens^
        self.pos = 0
        self.nodes = List[AstNode]()

    fn push_node(mut self, var node: AstNode) -> Int:
        var idx = len(self.nodes)
        self.nodes.append(node^)
        return idx

    fn parse_expr(mut self) -> ParseResult:
        if self.pos >= len(self.tokens):
            return ParseResult(-1, "syntax_error")
        var tok = self.tokens[self.pos]
        self.pos += 1

        if tok == ")":
            return ParseResult(-1, "syntax_error")
        if tok != "(":
            if is_number(tok):
                try:
                    var val = atof(tok)
                    var idx = self.push_node(
                        AstNode(0, val, String(), 0, -1, -1, List[Int]())
                    )
                    return ParseResult(idx, String())
                except:
                    return ParseResult(-1, "syntax_error")
            if is_ident(tok):
                var idx = self.push_node(
                    AstNode(1, 0.0, tok, 0, -1, -1, List[Int]())
                )
                return ParseResult(idx, String())
            return ParseResult(-1, "syntax_error")

        if self.pos >= len(self.tokens) or self.tokens[self.pos] == ")":
            return ParseResult(-1, "syntax_error")
        var head = self.tokens[self.pos]
        self.pos += 1

        if head == "let":
            if self.pos >= len(self.tokens):
                return ParseResult(-1, "syntax_error")
            var name = self.tokens[self.pos]
            self.pos += 1
            if not is_ident(name):
                return ParseResult(-1, "syntax_error")
            var val_res = self.parse_expr()
            if len(val_res.err_tag) > 0:
                return val_res^
            var body_res = self.parse_expr()
            if len(body_res.err_tag) > 0:
                return body_res^
            if self.pos >= len(self.tokens) or self.tokens[self.pos] != ")":
                return ParseResult(-1, "syntax_error")
            self.pos += 1
            var idx = self.push_node(
                AstNode(4, 0.0, name, 0, val_res.node_idx, body_res.node_idx, List[Int]())
            )
            return ParseResult(idx, String())

        if head == "call":
            if self.pos >= len(self.tokens):
                return ParseResult(-1, "syntax_error")
            var name = self.tokens[self.pos]
            self.pos += 1
            if not is_ident(name):
                return ParseResult(-1, "syntax_error")
            var args = List[Int]()
            while self.pos < len(self.tokens) and self.tokens[self.pos] != ")":
                var arg_res = self.parse_expr()
                if len(arg_res.err_tag) > 0:
                    return arg_res^
                args.append(arg_res.node_idx)
            if self.pos >= len(self.tokens) or self.tokens[self.pos] != ")":
                return ParseResult(-1, "syntax_error")
            self.pos += 1
            var idx = self.push_node(
                AstNode(5, 0.0, name, 0, -1, -1, args^)
            )
            return ParseResult(idx, String())

        if head == "neg" or head == "+" or head == "-" or head == "*" or head == "/":
            var args = List[Int]()
            while self.pos < len(self.tokens) and self.tokens[self.pos] != ")":
                var arg_res = self.parse_expr()
                if len(arg_res.err_tag) > 0:
                    return arg_res^
                args.append(arg_res.node_idx)
            if self.pos >= len(self.tokens) or self.tokens[self.pos] != ")":
                return ParseResult(-1, "syntax_error")
            self.pos += 1
            if head == "neg":
                if len(args) != 1:
                    return ParseResult(-1, "arity_mismatch")
                var idx = self.push_node(
                    AstNode(2, 0.0, String(), 0, args[0], -1, List[Int]())
                )
                return ParseResult(idx, String())
            if len(args) != 2:
                return ParseResult(-1, "arity_mismatch")
            var op = 0
            if head == "-":
                op = 1
            elif head == "*":
                op = 2
            elif head == "/":
                op = 3
            var idx = self.push_node(
                AstNode(3, 0.0, String(), op, args[0], args[1], List[Int]())
            )
            return ParseResult(idx, String())

        return ParseResult(-1, "syntax_error")


fn eval_node(
    nodes: List[AstNode],
    idx: Int,
    mut env: List[EnvBinding],
) -> EvalResult:
    var kind = nodes[idx].kind
    if kind == 0:
        return EvalResult(True, nodes[idx].num_val, String())
    if kind == 1:
        var target = nodes[idx].text
        var i = len(env) - 1
        while i >= 0:
            if env[i].name == target:
                return EvalResult(True, env[i].value, String())
            i -= 1
        return EvalResult(False, 0.0, "unbound_variable")
    if kind == 2:
        var sub = eval_node(nodes, nodes[idx].left, env)
        if not sub.ok:
            return sub^
        var v = -sub.value
        if not is_finite(v):
            return EvalResult(False, 0.0, "division_by_zero")
        return EvalResult(True, v, String())
    if kind == 3:
        var lhs = eval_node(nodes, nodes[idx].left, env)
        if not lhs.ok:
            return lhs^
        var rhs = eval_node(nodes, nodes[idx].right, env)
        if not rhs.ok:
            return rhs^
        var op = nodes[idx].op
        var out: Float64 = 0.0
        if op == 0:
            out = lhs.value + rhs.value
        elif op == 1:
            out = lhs.value - rhs.value
        elif op == 2:
            out = lhs.value * rhs.value
        else:
            if rhs.value == 0.0:
                return EvalResult(False, 0.0, "division_by_zero")
            out = lhs.value / rhs.value
        if not is_finite(out):
            return EvalResult(False, 0.0, "division_by_zero")
        return EvalResult(True, out, String())
    if kind == 4:
        var val_res = eval_node(nodes, nodes[idx].left, env)
        if not val_res.ok:
            return val_res^
        env.append(EnvBinding(nodes[idx].text, val_res.value))
        var body_res = eval_node(nodes, nodes[idx].right, env)
        _ = env.pop()
        return body_res^

    var fn_name = nodes[idx].text
    var expected = -1
    if fn_name == "abs":
        expected = 1
    elif fn_name == "min" or fn_name == "max" or fn_name == "pow":
        expected = 2
    elif fn_name == "clamp":
        expected = 3
    else:
        return EvalResult(False, 0.0, "unknown_function")

    var arg_count = len(nodes[idx].args)
    if arg_count != expected:
        return EvalResult(False, 0.0, "arity_mismatch")

    var vals = List[Float64](capacity=arg_count)
    for k in range(arg_count):
        var ares = eval_node(nodes, nodes[idx].args[k], env)
        if not ares.ok:
            return ares^
        vals.append(ares.value)

    var out: Float64 = 0.0
    if fn_name == "abs":
        out = -vals[0] if vals[0] < 0.0 else vals[0]
    elif fn_name == "min":
        out = vals[0] if vals[0] < vals[1] else vals[1]
    elif fn_name == "max":
        out = vals[0] if vals[0] > vals[1] else vals[1]
    elif fn_name == "pow":
        out = vals[0] ** vals[1]
    else:
        var x = vals[0]
        var lo = vals[1]
        var hi = vals[2]
        var clamped_lo = lo if x < lo else x
        out = hi if clamped_lo > hi else clamped_lo

    if not is_finite(out):
        return EvalResult(False, 0.0, "division_by_zero")
    return EvalResult(True, out, String())


fn main() raises:
    var args = argv()
    if len(args) < 2:
        raise Error("Usage: program <input_file>")

    var file_path = String(args[1])
    var content: String
    with open(file_path, "r") as handle:
        content = handle.read()

    var lines = content.split("\n")
    var out = String()
    var env = List[EnvBinding]()

    for i in range(len(lines)):
        var line = String(lines[i].strip())
        if len(line) == 0 or line.startswith("#"):
            continue
        var parser = Parser(tokenize(line))
        var pres = parser.parse_expr()
        if len(pres.err_tag) > 0:
            out += "error " + pres.err_tag + "\n"
            continue
        if parser.pos != len(parser.tokens):
            out += "error syntax_error\n"
            continue
        env.clear()
        var eres = eval_node(parser.nodes, pres.node_idx, env)
        if eres.ok:
            var v = eres.value
            if (v if v >= 0.0 else -v) < 1e-12:
                v = 0.0
            out += "ok " + format_fixed(v, 6) + "\n"
        else:
            out += "error " + eres.err_tag + "\n"

    if len(out) > 0:
        print(out, end="")
