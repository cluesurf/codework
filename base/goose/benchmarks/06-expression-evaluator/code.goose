// Authored from upstream Goose documentation awaiting maintainer execution verification.
// Recursive-descent S-expression parser and lexical-scope evaluator.

import math;

enum EvalResult {
    Ok(f64),
    Err(u8[:]),
}

struct EnvBinding {
    name: u8[:],
    value: f64,
}

fn is_space(b: u8) -> bool {
    return b == 32 || b == 9 || b == 10 || b == 13;
}

fn is_digit(b: u8) -> bool {
    return b >= 48 && b <= 57;
}

fn is_ident_start(b: u8) -> bool {
    return (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || b == 95;
}

fn is_ident_char(b: u8) -> bool {
    return is_ident_start(b) || is_digit(b);
}

fn is_ident(tok: u8[:]) -> bool {
    if tok.len == 0 || !is_ident_start(tok[0]) {
        return false;
    }
    for i in 1..tok.len {
        if !is_ident_char(tok[i]) {
            return false;
        }
    }
    return true;
}

fn is_number(tok: u8[:]) -> bool {
    var i: i64 = 0;
    if tok.len == 0 { return false; }
    if tok[0] == 45 {
        i = 1;
        if i >= tok.len { return false; }
    }
    var saw_dot = false;
    var int_digits: i64 = 0;
    var frac_digits: i64 = 0;
    while i < tok.len {
        let b = tok[i];
        if b == 46 {
            if saw_dot { return false; }
            saw_dot = true;
        } else if is_digit(b) {
            if saw_dot { frac_digits = frac_digits + 1; }
            else { int_digits = int_digits + 1; }
        } else {
            return false;
        }
        i = i + 1;
    }
    if int_digits == 0 { return false; }
    if saw_dot && frac_digits == 0 { return false; }
    return true;
}

fn parse_number(tok: u8[:]) -> f64 {
    var i: i64 = 0;
    var sign: f64 = 1.0;
    if tok[0] == 45 {
        sign = -1.0;
        i = 1;
    }
    var value: f64 = 0.0;
    while i < tok.len && tok[i] != 46 {
        value = value * 10.0 + ((tok[i] - 48) as f64);
        i = i + 1;
    }
    if i < tok.len && tok[i] == 46 {
        i = i + 1;
        var scale: f64 = 0.1;
        while i < tok.len {
            value = value + ((tok[i] - 48) as f64) * scale;
            scale = scale * 0.1;
            i = i + 1;
        }
    }
    return sign * value;
}

fn tokenize(line: u8[:]) -> u8[:][>..] {
    var tokens: u8[:][>..] = [];
    var i: i64 = 0;
    while i < line.len {
        while i < line.len && is_space(line[i]) {
            i = i + 1;
        }
        if i >= line.len { break; }
        if line[i] == 40 || line[i] == 41 {
            tokens.push(line[i..(i + 1)]);
            i = i + 1;
        } else {
            let start = i;
            while i < line.len && !is_space(line[i]) && line[i] != 40 && line[i] != 41 {
                i = i + 1;
            }
            tokens.push(line[start..i]);
        }
    }
    return tokens;
}

struct ParserState {
    tokens: u8[:][:],
    position: i64,
}

fn eval_tokens(state: ParserState, env: EnvBinding[>..]) -> EvalResult {
    if state.position >= state.tokens.len {
        return EvalResult.Err("syntax_error");
    }
    let tok = state.tokens[state.position];
    state.position = state.position + 1;

    if tok == ")" {
        return EvalResult.Err("syntax_error");
    }
    if tok != "(" {
        if is_number(tok) {
            return EvalResult.Ok(parse_number(tok));
        }
        if is_ident(tok) {
            var idx = env.len;
            while idx > 0 {
                idx = idx - 1;
                if env[idx].name == tok {
                    return EvalResult.Ok(env[idx].value);
                }
            }
            return EvalResult.Err("unbound_variable");
        }
        return EvalResult.Err("syntax_error");
    }

    if state.position >= state.tokens.len || state.tokens[state.position] == ")" {
        return EvalResult.Err("syntax_error");
    }
    let head = state.tokens[state.position];
    state.position = state.position + 1;

    if head == "let" {
        if state.position >= state.tokens.len {
            return EvalResult.Err("syntax_error");
        }
        let name = state.tokens[state.position];
        state.position = state.position + 1;
        if !is_ident(name) {
            return EvalResult.Err("syntax_error");
        }
        let val_res = eval_tokens(state, env);
        match val_res {
            EvalResult.Err(tag) => { return EvalResult.Err(tag); },
            EvalResult.Ok(v) => {
                env.push(EnvBinding { name, v });
                let body_res = eval_tokens(state, env);
                env.pop();
                if state.position >= state.tokens.len || state.tokens[state.position] != ")" {
                    return EvalResult.Err("syntax_error");
                }
                state.position = state.position + 1;
                return body_res;
            }
        }
    }

    if head == "call" {
        if state.position >= state.tokens.len {
            return EvalResult.Err("syntax_error");
        }
        let fn_name = state.tokens[state.position];
        state.position = state.position + 1;
        if !is_ident(fn_name) {
            return EvalResult.Err("syntax_error");
        }
        var args: f64[>..] = [];
        while state.position < state.tokens.len && state.tokens[state.position] != ")" {
            let arg_res = eval_tokens(state, env);
            match arg_res {
                EvalResult.Err(tag) => { return EvalResult.Err(tag); },
                EvalResult.Ok(v) => { args.push(v); },
            }
        }
        if state.position >= state.tokens.len || state.tokens[state.position] != ")" {
            return EvalResult.Err("syntax_error");
        }
        state.position = state.position + 1;

        var expected: i64 = -1;
        if fn_name == "abs" { expected = 1; }
        else if fn_name == "min" || fn_name == "max" || fn_name == "pow" { expected = 2; }
        else if fn_name == "clamp" { expected = 3; }
        else { return EvalResult.Err("unknown_function"); }

        if args.len != expected {
            return EvalResult.Err("arity_mismatch");
        }

        var out: f64 = 0.0;
        if fn_name == "abs" {
            out = math.abs(args[0]);
        } else if fn_name == "min" {
            out = if args[0] < args[1] { args[0] } else { args[1] };
        } else if fn_name == "max" {
            out = if args[0] > args[1] { args[0] } else { args[1] };
        } else if fn_name == "pow" {
            out = math.pow(args[0], args[1]);
        } else {
            let hi_lo = if args[0] > args[1] { args[0] } else { args[1] };
            out = if hi_lo < args[2] { hi_lo } else { args[2] };
        }
        if !math.is_finite(out) {
            return EvalResult.Err("division_by_zero");
        }
        return EvalResult.Ok(out);
    }

    if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/" {
        var args: f64[>..] = [];
        while state.position < state.tokens.len && state.tokens[state.position] != ")" {
            let arg_res = eval_tokens(state, env);
            match arg_res {
                EvalResult.Err(tag) => { return EvalResult.Err(tag); },
                EvalResult.Ok(v) => { args.push(v); },
            }
        }
        if state.position >= state.tokens.len || state.tokens[state.position] != ")" {
            return EvalResult.Err("syntax_error");
        }
        state.position = state.position + 1;

        if head == "neg" {
            if args.len != 1 { return EvalResult.Err("arity_mismatch"); }
            let out = -args[0];
            if !math.is_finite(out) { return EvalResult.Err("division_by_zero"); }
            return EvalResult.Ok(out);
        }
        if args.len != 2 { return EvalResult.Err("arity_mismatch"); }
        var out: f64 = 0.0;
        if head == "+" { out = args[0] + args[1]; }
        else if head == "-" { out = args[0] - args[1]; }
        else if head == "*" { out = args[0] * args[1]; }
        else {
            if args[1] == 0.0 { return EvalResult.Err("division_by_zero"); }
            out = args[0] / args[1];
        }
        if !math.is_finite(out) { return EvalResult.Err("division_by_zero"); }
        return EvalResult.Ok(out);
    }

    return EvalResult.Err("syntax_error");
}

fn evaluate_line(line: u8[:]) -> EvalResult {
    let tokens = tokenize(line);
    var state = ParserState { tokens, 0 };
    var env: EnvBinding[>..] = [];
    let res = eval_tokens(state, env);
    match res {
        EvalResult.Err(tag) => { return EvalResult.Err(tag); },
        EvalResult.Ok(v) => {
            if state.position != tokens.len {
                return EvalResult.Err("syntax_error");
            }
            return EvalResult.Ok(v);
        }
    }
}
