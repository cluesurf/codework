import std.fmt;
import std.math;

enum EvalError {
    SyntaxError,
    UnboundVariable,
    UnknownFunction,
    ArityMismatch,
    DivisionByZero,
}

union Token {
    lparen: void;
    rparen: void;
    number: f64;
    ident: string;
    op: string;
}

union Expr {
    num: f64;
    var_ref: string;
    neg: ^Expr;
    bin: BinExpr;
    let_bind: LetExpr;
    call: CallExpr;
}

struct BinExpr {
    op: string;
    left: ^Expr;
    right: ^Expr;
}

struct LetExpr {
    name: string;
    value_expr: ^Expr;
    body_expr: ^Expr;
}

struct CallExpr {
    name: string;
    args: List<^Expr>;
}

struct Parser {
    tokens: List<Token>;
    index: i64;
}

fn error_tag(err: EvalError): string {
    switch err {
        case EvalError.SyntaxError: return "syntax_error";
        case EvalError.UnboundVariable: return "unbound_variable";
        case EvalError.UnknownFunction: return "unknown_function";
        case EvalError.ArityMismatch: return "arity_mismatch";
        case EvalError.DivisionByZero: return "division_by_zero";
    }
}

fn is_digit(b: u8): bool {
    return b >= 48 && b <= 57;
}

fn is_ident_start(b: u8): bool {
    return (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || b == 95;
}

fn is_ident_char(b: u8): bool {
    return is_ident_start(b) || is_digit(b);
}

fn tokenize(source: string): List<Token>!EvalError {
    const bytes: List<u8> = source.as_bytes();
    var tokens: List<Token> = List<Token>.new();
    var i: i64 = 0;
    while i < bytes.len() {
        const b: u8 = bytes[i];
        if b == 32 || b == 9 || b == 13 || b == 10 {
            i = i + 1;
        } else if b == 40 {
            tokens.push(Token.lparen{});
            i = i + 1;
        } else if b == 41 {
            tokens.push(Token.rparen{});
            i = i + 1;
        } else if is_digit(b) || (b == 45 && i + 1 < bytes.len() && is_digit(bytes[i + 1])) {
            const start: i64 = i;
            if b == 45 { i = i + 1; }
            while i < bytes.len() && is_digit(bytes[i]) { i = i + 1; }
            if i < bytes.len() && bytes[i] == 46 {
                i = i + 1;
                if i >= bytes.len() || !is_digit(bytes[i]) {
                    throw EvalError.SyntaxError;
                }
                while i < bytes.len() && is_digit(bytes[i]) { i = i + 1; }
            }
            if i < bytes.len() && is_ident_start(bytes[i]) {
                throw EvalError.SyntaxError;
            }
            const parsed: ?f64 = std.fmt.parse_f64(source.slice(start, i));
            if parsed == none { throw EvalError.SyntaxError; }
            tokens.push(Token.number(parsed!));
        } else if b == 43 || b == 45 || b == 42 || b == 47 {
            tokens.push(Token.op(source.slice(i, i + 1)));
            i = i + 1;
        } else if is_ident_start(b) {
            const start: i64 = i;
            while i < bytes.len() && is_ident_char(bytes[i]) { i = i + 1; }
            tokens.push(Token.ident(source.slice(start, i)));
        } else {
            throw EvalError.SyntaxError;
        }
    }
    return tokens;
}

fn parse_expr(p: &mut Parser): ^Expr!EvalError {
    if p.index >= p.tokens.len() {
        throw EvalError.SyntaxError;
    }
    const tok: Token = p.tokens[p.index];
    p.index = p.index + 1;
    switch tok {
        case Token.number(v): return new Expr.num(v);
        case Token.ident(name): return new Expr.var_ref(name);
        case Token.lparen: return parse_list(p)!;
        case Token.rparen: throw EvalError.SyntaxError;
        case Token.op(_): throw EvalError.SyntaxError;
    }
}

fn parse_list(p: &mut Parser): ^Expr!EvalError {
    if p.index >= p.tokens.len() {
        throw EvalError.SyntaxError;
    }
    const head: Token = p.tokens[p.index];
    p.index = p.index + 1;
    switch head {
        case Token.op(op): {
            var args: List<^Expr> = List<^Expr>.new();
            while p.index < p.tokens.len() {
                switch p.tokens[p.index] {
                    case Token.rparen: {
                        p.index = p.index + 1;
                        if args.len() != 2 { throw EvalError.ArityMismatch; }
                        return new Expr.bin(BinExpr{ op: op, left: args[0], right: args[1] });
                    }
                    default: {
                        args.push(parse_expr(p)!);
                    }
                }
            }
            throw EvalError.SyntaxError;
        }
        case Token.ident(word): {
            if word == "neg" {
                var args: List<^Expr> = List<^Expr>.new();
                while p.index < p.tokens.len() {
                    switch p.tokens[p.index] {
                        case Token.rparen: {
                            p.index = p.index + 1;
                            if args.len() != 1 { throw EvalError.ArityMismatch; }
                            return new Expr.neg(args[0]);
                        }
                        default: args.push(parse_expr(p)!);
                    }
                }
                throw EvalError.SyntaxError;
            } else if word == "let" {
                if p.index >= p.tokens.len() { throw EvalError.SyntaxError; }
                var name: string = "";
                switch p.tokens[p.index] {
                    case Token.ident(id): {
                        p.index = p.index + 1;
                        name = id;
                    }
                    default: throw EvalError.SyntaxError;
                }
                const val_expr: ^Expr = parse_expr(p)!;
                const body_expr: ^Expr = parse_expr(p)!;
                if p.index >= p.tokens.len() { throw EvalError.SyntaxError; }
                switch p.tokens[p.index] {
                    case Token.rparen: {
                        p.index = p.index + 1;
                        return new Expr.let_bind(LetExpr{
                            name: name,
                            value_expr: val_expr,
                            body_expr: body_expr,
                        });
                    }
                    default: throw EvalError.SyntaxError;
                }
            } else if word == "call" {
                if p.index >= p.tokens.len() { throw EvalError.SyntaxError; }
                var fn_name: string = "";
                switch p.tokens[p.index] {
                    case Token.ident(id): {
                        p.index = p.index + 1;
                        fn_name = id;
                    }
                    default: throw EvalError.SyntaxError;
                }
                var args: List<^Expr> = List<^Expr>.new();
                while p.index < p.tokens.len() {
                    switch p.tokens[p.index] {
                        case Token.rparen: {
                            p.index = p.index + 1;
                            return new Expr.call(CallExpr{ name: fn_name, args: args });
                        }
                        default: args.push(parse_expr(p)!);
                    }
                }
                throw EvalError.SyntaxError;
            } else {
                throw EvalError.SyntaxError;
            }
        }
        default: throw EvalError.SyntaxError;
    }
}

fn eval_expr(expr: &Expr, env: &Map<string, f64>): f64!EvalError {
    switch expr {
        case Expr.num(v): return v;
        case Expr.var_ref(name): {
            const found: ?f64 = env.get(name);
            if found == none { throw EvalError.UnboundVariable; }
            return found!;
        }
        case Expr.neg(inner): {
            return -(eval_expr(inner, env)!);
        }
        case Expr.bin(b): {
            const left: f64 = eval_expr(b.left, env)!;
            const right: f64 = eval_expr(b.right, env)!;
            var res: f64 = 0.0;
            if b.op == "+" { res = left + right; }
            else if b.op == "-" { res = left - right; }
            else if b.op == "*" { res = left * right; }
            else if b.op == "/" {
                if right == 0.0 { throw EvalError.DivisionByZero; }
                res = left / right;
            } else {
                throw EvalError.SyntaxError;
            }
            if !std.math.is_finite(res) { throw EvalError.DivisionByZero; }
            return res;
        }
        case Expr.let_bind(lb): {
            const val: f64 = eval_expr(lb.value_expr, env)!;
            var next_env: Map<string, f64> = env.clone();
            next_env.set(lb.name, val);
            return eval_expr(lb.body_expr, &next_env)!;
        }
        case Expr.call(c): {
            var vals: List<f64> = List<f64>.new();
            for arg in c.args {
                vals.push(eval_expr(arg, env)!);
            }
            var res: f64 = 0.0;
            if c.name == "abs" {
                if vals.len() != 1 { throw EvalError.ArityMismatch; }
                res = std.math.abs(vals[0]);
            } else if c.name == "min" {
                if vals.len() != 2 { throw EvalError.ArityMismatch; }
                res = if vals[0] < vals[1] { vals[0] } else { vals[1] };
            } else if c.name == "max" {
                if vals.len() != 2 { throw EvalError.ArityMismatch; }
                res = if vals[0] > vals[1] { vals[0] } else { vals[1] };
            } else if c.name == "pow" {
                if vals.len() != 2 { throw EvalError.ArityMismatch; }
                res = std.math.pow(vals[0], vals[1]);
            } else if c.name == "clamp" {
                if vals.len() != 3 { throw EvalError.ArityMismatch; }
                const hi: f64 = if vals[0] > vals[1] { vals[0] } else { vals[1] };
                res = if hi < vals[2] { hi } else { vals[2] };
            } else {
                throw EvalError.UnknownFunction;
            }
            if !std.math.is_finite(res) { throw EvalError.DivisionByZero; }
            return res;
        }
    }
}

fn evaluate_line(line: string): f64!EvalError {
    const tokens: List<Token> = tokenize(line)!;
    if tokens.len() == 0 { throw EvalError.SyntaxError; }
    var parser: Parser = Parser{ tokens: tokens, index: 0 };
    const ast: ^Expr = parse_expr(&mut parser)!;
    if parser.index != parser.tokens.len() { throw EvalError.SyntaxError; }
    const env: Map<string, f64> = Map<string, f64>.new();
    const val: f64 = eval_expr(ast, &env)!;
    return if val > -0.0000005 && val < 0.0000005 { 0.0 } else { val };
}
