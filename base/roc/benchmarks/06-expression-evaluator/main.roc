app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
}

import pf.File
import pf.Stdout
import pf.Stderr
import pf.OsStr exposing [OsStr]

BinOp : [Add, Sub, Mul, Div]

Expr : [
    Number(F64),
    Variable(Str),
    Neg(Expr),
    Binary(BinOp, Expr, Expr),
    LetBind(Str, Expr, Expr),
    Call(Str, List(Expr)),
]

EvalError : [
    SyntaxError,
    UnboundVariable,
    UnknownFunction,
    ArityMismatch,
    DivisionByZero,
]

error_tag : EvalError -> Str
error_tag = |err| {
    match err {
        SyntaxError => "syntax_error"
        UnboundVariable => "unbound_variable"
        UnknownFunction => "unknown_function"
        ArityMismatch => "arity_mismatch"
        DivisionByZero => "division_by_zero"
    }
}

is_ws : U8 -> Bool
is_ws = |b| b == 32 || b == 9 || b == 10 || b == 13 || b == 11 || b == 12

is_finite_f64 : F64 -> Bool
is_finite_f64 = |v| v == v && (v - v) == 0.0

is_ident : Str -> Bool
is_ident = |tok| {
    bytes = Str.to_utf8(tok)
    if List.is_empty(bytes) {
        Bool.false
    } else {
        first = Result.with_default(List.get(bytes, 0), 0)
        valid_first = (first >= 65 && first <= 90) || (first >= 97 && first <= 122) || first == 95
        if !valid_first {
            Bool.false
        } else {
            var $ok = Bool.true
            var $i : U64 = 1
            while $i < List.len(bytes) {
                b = Result.with_default(List.get(bytes, $i), 0)
                valid = (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 95
                if !valid {
                    $ok = Bool.false
                    break
                }
                $i = $i + 1
            }
            $ok
        }
    }
}

is_number_token : Str -> Bool
is_number_token = |tok| {
    bytes = Str.to_utf8(tok)
    len = List.len(bytes)
    if len == 0 {
        Bool.false
    } else {
        var $i : U64 = 0
        if Result.with_default(List.get(bytes, 0), 0) == 45 {
            $i = 1
            if $i >= len {
                return Bool.false
            }
        }
        int_start = $i
        while $i < len {
            b = Result.with_default(List.get(bytes, $i), 0)
            if b >= 48 && b <= 57 {
                $i = $i + 1
            } else {
                break
            }
        }
        if $i == int_start {
            Bool.false
        } else if $i == len {
            Bool.true
        } else if Result.with_default(List.get(bytes, $i), 0) != 46 {
            Bool.false
        } else {
            $i = $i + 1
            frac_start = $i
            while $i < len {
                b = Result.with_default(List.get(bytes, $i), 0)
                if b >= 48 && b <= 57 {
                    $i = $i + 1
                } else {
                    break
                }
            }
            $i > frac_start && $i == len
        }
    }
}

tokenize : Str -> List(Str)
tokenize = |line| {
    bytes = Str.to_utf8(line)
    len = List.len(bytes)
    var $tokens : List(Str) = []
    var $i : U64 = 0
    while $i < len {
        b = Result.with_default(List.get(bytes, $i), 0)
        if is_ws(b) {
            $i = $i + 1
            continue
        }
        if b == 40 {
            $tokens = List.append($tokens, "(")
            $i = $i + 1
            continue
        }
        if b == 41 {
            $tokens = List.append($tokens, ")")
            $i = $i + 1
            continue
        }
        start = $i
        while $i < len {
            cur = Result.with_default(List.get(bytes, $i), 0)
            if is_ws(cur) || cur == 40 || cur == 41 {
                break
            }
            $i = $i + 1
        }
        slice = List.sublist(bytes, { start, len: $i - start })
        $tokens = List.append($tokens, Result.with_default(Str.from_utf8(slice), ""))
    }
    $tokens
}

parse_arg_list : List(Str), U64, List(Expr) -> Try((List(Expr), U64), EvalError)
parse_arg_list = |tokens, pos, acc| {
    match List.get(tokens, pos) {
        Err(_) => Err(SyntaxError)
        Ok(")") => Ok((acc, pos + 1))
        Ok(_) => {
            (expr, next_pos) = parse_expr(tokens, pos)?
            parse_arg_list(tokens, next_pos, List.append(acc, expr))
        }
    }
}

parse_expr : List(Str), U64 -> Try((Expr, U64), EvalError)
parse_expr = |tokens, pos| {
    tok = match List.get(tokens, pos) {
        Ok(t) => t
        Err(_) => return Err(SyntaxError)
    }
    if tok == ")" {
        return Err(SyntaxError)
    }
    if tok != "(" {
        if is_number_token(tok) {
            match Str.to_f64(tok) {
                Ok(v) => return Ok((Number(v), pos + 1))
                Err(_) => return Err(SyntaxError)
            }
        }
        if is_ident(tok) {
            return Ok((Variable(tok), pos + 1))
        }
        return Err(SyntaxError)
    }

    head = match List.get(tokens, pos + 1) {
        Ok(")") => return Err(SyntaxError)
        Ok(h) => h
        Err(_) => return Err(SyntaxError)
    }

    if head == "let" {
        var_name = match List.get(tokens, pos + 2) {
            Ok(name) => name
            Err(_) => return Err(SyntaxError)
        }
        if !is_ident(var_name) {
            return Err(SyntaxError)
        }
        (val_expr, after_val) = parse_expr(tokens, pos + 3)?
        (body_expr, after_body) = parse_expr(tokens, after_val)?
        match List.get(tokens, after_body) {
            Ok(")") => Ok((LetBind(var_name, val_expr, body_expr), after_body + 1))
            _ => Err(SyntaxError)
        }
    } else if head == "call" {
        fn_name = match List.get(tokens, pos + 2) {
            Ok(name) => name
            Err(_) => return Err(SyntaxError)
        }
        if !is_ident(fn_name) {
            return Err(SyntaxError)
        }
        (args, next_pos) = parse_arg_list(tokens, pos + 3, [])?
        Ok((Call(fn_name, args), next_pos))
    } else if head == "neg" {
        (args, next_pos) = parse_arg_list(tokens, pos + 2, [])?
        match args {
            [inner] => Ok((Neg(inner), next_pos))
            _ => Err(ArityMismatch)
        }
    } else if head == "+" || head == "-" || head == "*" || head == "/" {
        (args, next_pos) = parse_arg_list(tokens, pos + 2, [])?
        op = match head {
            "+" => Add
            "-" => Sub
            "*" => Mul
            _ => Div
        }
        match args {
            [left, right] => Ok((Binary(op, left, right), next_pos))
            _ => Err(ArityMismatch)
        }
    } else {
        Err(SyntaxError)
    }
}

parse_line : Str -> Try(Expr, EvalError)
parse_line = |line| {
    tokens = tokenize(line)
    (expr, end_pos) = parse_expr(tokens, 0)?
    if end_pos == List.len(tokens) {
        Ok(expr)
    } else {
        Err(SyntaxError)
    }
}

eval_expr : Expr, Dict(Str, F64) -> Try(F64, EvalError)
eval_expr = |expr, env| {
    match expr {
        Number(v) => Ok(v)
        Variable(name) =>
            match Dict.get(env, name) {
                Ok(v) => Ok(v)
                Err(_) => Err(UnboundVariable)
            }
        Neg(inner) => {
            v = eval_expr(inner, env)?
            Ok(0.0 - v)
        }
        Binary(op, left_expr, right_expr) => {
            l = eval_expr(left_expr, env)?
            r = eval_expr(right_expr, env)?
            out = match op {
                Add => l + r
                Sub => l - r
                Mul => l * r
                Div => {
                    if r == 0.0 {
                        return Err(DivisionByZero)
                    }
                    l / r
                }
            }
            if is_finite_f64(out) { Ok(out) } else { Err(DivisionByZero) }
        }
        LetBind(name, val_expr, body_expr) => {
            val = eval_expr(val_expr, env)?
            eval_expr(body_expr, Dict.insert(env, name, val))
        }
        Call(name, args) => {
            expected = match name {
                "abs" => 1u64
                "min" | "max" | "pow" => 2u64
                "clamp" => 3u64
                _ => return Err(UnknownFunction)
            }
            if List.len(args) != expected {
                return Err(ArityMismatch)
            }
            var $vals : List(F64) = []
            for arg in args {
                v = eval_expr(arg, env)?
                $vals = List.append($vals, v)
            }
            out = match (name, $vals) {
                ("abs", [x]) => Num.abs(x)
                ("min", [a, b]) => Num.min(a, b)
                ("max", [a, b]) => Num.max(a, b)
                ("pow", [a, b]) => Num.pow(a, b)
                ("clamp", [x, lo, hi]) => Num.min(Num.max(x, lo), hi)
                _ => return Err(ArityMismatch)
            }
            if is_finite_f64(out) { Ok(out) } else { Err(DivisionByZero) }
        }
    }
}

pad_left_zero : Str, U64 -> Str
pad_left_zero = |s, width| {
    var $out = s
    while List.len(Str.to_utf8($out)) < width {
        $out = "0${$out}"
    }
    $out
}

format_fixed_6 : F64 -> Str
format_fixed_6 = |value| {
    if Num.abs(value) < 1.0e-12 {
        "0.000000"
    } else {
        neg = value < 0.0
        scaled = Num.round(Num.abs(value) * 1_000_000.0)
        if scaled == 0 {
            "0.000000"
        } else {
            whole = scaled // 1_000_000
            frac = scaled % 1_000_000
            sign = if neg { "-" } else { "" }
            "${sign}${Num.to_str(whole)}.${pad_left_zero(Num.to_str(frac), 6)}"
        }
    }
}

main! : List(OsStr) => Try({}, _)
main! = |args| {
    input_path = match List.get(args, 0) {
        Ok(arg) => OsStr.display(arg)
        Err(_) => {
            Stderr.line!("Usage: main <input_file>")?
            return Err(Exit(1, "missing input_file"))
        }
    }

    bytes = File.read_bytes!(input_path)?
    content = Str.from_utf8(bytes)?
    var $out_lines : List(Str) = []

    for raw in Str.split_on(content, "\n") {
        line = Str.trim(raw)
        if Str.is_empty(line) || Str.starts_with(line, "#") {
            continue
        }
        res_line = match parse_line(line) {
            Ok(expr) =>
                match eval_expr(expr, Dict.empty({})) {
                    Ok(v) => "ok ${format_fixed_6(v)}"
                    Err(e) => "error ${error_tag(e)}"
                }
            Err(e) => "error ${error_tag(e)}"
        }
        $out_lines = List.append($out_lines, res_line)
    }

    Stdout.line!(Str.join_with($out_lines, "\n"))
}
