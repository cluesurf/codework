export enum EvalError {
    SyntaxError
    UnboundVariable
    UnknownFunction
    ArityMismatch
    DivisionByZero
}

export struct Expr {
    kind: String
    num: f64
    text: String
    args: List<Expr>
}

IsIdent(tok: &String): bool {
    if tok.Len() == 0 { return false }
    let b0 = tok.ByteAt(0)
    let ok0 = (b0 >= 65 && b0 <= 90) || (b0 >= 97 && b0 <= 122) || b0 == 95
    if !ok0 { return false }
    var i: i64 = 1
    while i < tok.Len() {
        let b = tok.ByteAt(i)
        let ok = (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 95
        if !ok { return false }
        i += 1
    }
    return true
}

IsNumber(tok: &String): bool {
    if tok.Len() == 0 { return false }
    var i: i64 = 0
    if tok.ByteAt(0) == 45 {
        if tok.Len() == 1 { return false }
        i = 1
    }
    var before: i64 = 0
    while i < tok.Len() && tok.ByteAt(i) >= 48 && tok.ByteAt(i) <= 57 {
        before += 1
        i += 1
    }
    if before == 0 { return false }
    if i == tok.Len() { return true }
    if tok.ByteAt(i) != 46 { return false }
    i += 1
    var after: i64 = 0
    while i < tok.Len() && tok.ByteAt(i) >= 48 && tok.ByteAt(i) <= 57 {
        after += 1
        i += 1
    }
    return after > 0 && i == tok.Len()
}

Tokenize(alloc: &Allocator, line: &String): AllocError!List<String> {
    var tokens = List<String>.New(alloc)
    var i: i64 = 0
    while i < line.Len() {
        let b = line.ByteAt(i)
        if b == 32 || b == 9 || b == 10 || b == 13 {
            i += 1
        } else if b == 40 {
            try tokens.Push(String.From("("))
            i += 1
        } else if b == 41 {
            try tokens.Push(String.From(")"))
            i += 1
        } else {
            let start = i
            while i < line.Len() {
                let c = line.ByteAt(i)
                if c == 32 || c == 9 || c == 10 || c == 13 || c == 40 || c == 41 { break }
                i += 1
            }
            try tokens.Push(try line.SliceCopy(alloc, start, i))
        }
    }
    return tokens
}

struct Parser {
    alloc: &Allocator
    tokens: &List<String>
    pos: i64
}

ParseExpr(p: &mut Parser): EvalError!Expr {
    if p.pos >= p.tokens.Len() { return EvalError.SyntaxError }
    let tok = p.tokens[p.pos]
    p.pos += 1
    if tok == ")" { return EvalError.SyntaxError }

    if tok != "(" {
        if IsNumber(&tok) {
            let v = Float.Parse(&tok) catch { return EvalError.SyntaxError }
            return Expr{ kind: String.From("num"), num: v, text: String.From(""), args: List<Expr>.New(p.alloc) }
        }
        if IsIdent(&tok) {
            return Expr{ kind: String.From("var"), num: 0.0, text: tok, args: List<Expr>.New(p.alloc) }
        }
        return EvalError.SyntaxError
    }

    if p.pos >= p.tokens.Len() || p.tokens[p.pos] == ")" { return EvalError.SyntaxError }
    let head = p.tokens[p.pos]
    p.pos += 1

    if head == "let" {
        if p.pos >= p.tokens.Len() { return EvalError.SyntaxError }
        let name = p.tokens[p.pos]
        p.pos += 1
        if !IsIdent(&name) { return EvalError.SyntaxError }
        let valExpr = try ParseExpr(p)
        let bodyExpr = try ParseExpr(p)
        if p.pos >= p.tokens.Len() || p.tokens[p.pos] != ")" { return EvalError.SyntaxError }
        p.pos += 1
        var pair = List<Expr>.New(p.alloc)
        pair.PushUnchecked(valExpr)
        pair.PushUnchecked(bodyExpr)
        return Expr{ kind: String.From("let"), num: 0.0, text: name, args: pair }
    }

    if head == "call" {
        if p.pos >= p.tokens.Len() { return EvalError.SyntaxError }
        let name = p.tokens[p.pos]
        p.pos += 1
        if !IsIdent(&name) { return EvalError.SyntaxError }
        var args = List<Expr>.New(p.alloc)
        while p.pos < p.tokens.Len() && p.tokens[p.pos] != ")" {
            args.PushUnchecked(try ParseExpr(p))
        }
        if p.pos >= p.tokens.Len() || p.tokens[p.pos] != ")" { return EvalError.SyntaxError }
        p.pos += 1
        return Expr{ kind: String.From("call"), num: 0.0, text: name, args: args }
    }

    if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/" {
        var args = List<Expr>.New(p.alloc)
        while p.pos < p.tokens.Len() && p.tokens[p.pos] != ")" {
            args.PushUnchecked(try ParseExpr(p))
        }
        if p.pos >= p.tokens.Len() || p.tokens[p.pos] != ")" { return EvalError.SyntaxError }
        p.pos += 1
        if head == "neg" {
            if args.Len() != 1 { return EvalError.ArityMismatch }
            return Expr{ kind: String.From("neg"), num: 0.0, text: String.From(""), args: args }
        }
        if args.Len() != 2 { return EvalError.ArityMismatch }
        return Expr{ kind: String.From("bin"), num: 0.0, text: head, args: args }
    }

    return EvalError.SyntaxError
}

EvalExpr(alloc: &Allocator, expr: &Expr, env: &Map<String, f64>): EvalError!f64 {
    if expr.kind == "num" { return expr.num }
    if expr.kind == "var" {
        return env.Get(expr.text) catch { return EvalError.UnboundVariable }
    }
    if expr.kind == "neg" {
        return -(try EvalExpr(alloc, &expr.args[0], env))
    }
    if expr.kind == "bin" {
        let left = try EvalExpr(alloc, &expr.args[0], env)
        let right = try EvalExpr(alloc, &expr.args[1], env)
        var out: f64 = 0.0
        if expr.text == "+" { out = left + right }
        else if expr.text == "-" { out = left - right }
        else if expr.text == "*" { out = left * right }
        else {
            if right == 0.0 { return EvalError.DivisionByZero }
            out = left / right
        }
        if !Float.IsFinite(out) { return EvalError.DivisionByZero }
        return out
    }
    if expr.kind == "let" {
        let val = try EvalExpr(alloc, &expr.args[0], env)
        var child = env.Clone(alloc)
        defer child.Free()
        child.SetUnchecked(expr.text, val)
        return try EvalExpr(alloc, &expr.args[1], &child)
    }
    if expr.kind == "call" {
        var expected: i64 = -1
        if expr.text == "abs" { expected = 1 }
        else if expr.text == "min" || expr.text == "max" || expr.text == "pow" { expected = 2 }
        else if expr.text == "clamp" { expected = 3 }
        if expected < 0 { return EvalError.UnknownFunction }
        if expr.args.Len() != expected { return EvalError.ArityMismatch }

        var vals = List<f64>.New(alloc)
        defer vals.Free()
        var i: i64 = 0
        while i < expr.args.Len() {
            vals.PushUnchecked(try EvalExpr(alloc, &expr.args[i], env))
            i += 1
        }

        var out: f64 = 0.0
        if expr.text == "abs" { out = Float.Abs(vals[0]) }
        else if expr.text == "min" { out = if vals[0] < vals[1] { vals[0] } else { vals[1] } }
        else if expr.text == "max" { out = if vals[0] > vals[1] { vals[0] } else { vals[1] } }
        else if expr.text == "pow" { out = Float.Pow(vals[0], vals[1]) }
        else {
            let lo = if vals[0] > vals[1] { vals[0] } else { vals[1] }
            out = if lo < vals[2] { lo } else { vals[2] }
        }
        if !Float.IsFinite(out) { return EvalError.DivisionByZero }
        return out
    }
    return EvalError.SyntaxError
}

ErrorTag(err: EvalError): String {
    if err == EvalError.UnboundVariable { return String.From("unbound_variable") }
    if err == EvalError.UnknownFunction { return String.From("unknown_function") }
    if err == EvalError.ArityMismatch { return String.From("arity_mismatch") }
    if err == EvalError.DivisionByZero { return String.From("division_by_zero") }
    return String.From("syntax_error")
}

export EvaluateLine(alloc: &Allocator, line: &String): AllocError!String {
    let tokens = try Tokenize(alloc, line)
    var parser = Parser{ alloc: alloc, tokens: &tokens, pos: 0 }
    let expr = ParseExpr(&mut parser) catch err {
        return try String.Format(alloc, "error {tag}", (tag: ErrorTag(err)))
    }
    if parser.pos != tokens.Len() {
        return String.From("error syntax_error")
    }
    var env = Map<String, f64>.New(alloc)
    defer env.Free()
    let val = EvalExpr(alloc, &expr, &env) catch err {
        return try String.Format(alloc, "error {tag}", (tag: ErrorTag(err)))
    }
    let normalized = if Float.Abs(val) < 1e-12 { 0.0 } else { val }
    return try String.Format(alloc, "ok {v:.6}", (v: normalized))
}
