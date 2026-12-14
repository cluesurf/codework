// 06-expression-evaluator in ManiT (three-state Result<EvalStep, str>)

use std::fmt;
use std::math;

struct Binding {
    name: str,
    value: f64,
}

struct EvalStep {
    value: f64,
    next_index: int,
}

fn is_digit(code: int) -> bool3 {
    if code >= 48 && code <= 57 {
        return True;
    }
    return False;
}

fn is_ident_start(code: int) -> bool3 {
    if (code >= 65 && code <= 90) || (code >= 97 && code <= 122) || code == 95 {
        return True;
    }
    return False;
}

fn is_valid_identifier(token: str) -> bool3 {
    let bytes = token.bytes();
    if bytes.len() == 0 || is_ident_start(bytes[0]) != True {
        return False;
    }
    let mut index = 1;
    while index < bytes.len() {
        let code = bytes[index];
        if is_ident_start(code) != True && is_digit(code) != True {
            return False;
        }
        index = index + 1;
    }
    return True;
}

fn is_valid_number(token: str) -> bool3 {
    let bytes = token.bytes();
    let length = bytes.len();
    if length == 0 {
        return False;
    }
    let mut index = 0;
    if bytes[0] == 45 {
        index = 1;
        if index >= length {
            return False;
        }
    }
    let mut seen_digit = False;
    let mut seen_dot = False;
    while index < length {
        let code = bytes[index];
        if is_digit(code) == True {
            seen_digit = True;
        } else if code == 46 && seen_dot == False && seen_digit == True {
            seen_dot = True;
            if index + 1 >= length || is_digit(bytes[index + 1]) != True {
                return False;
            }
        } else {
            return False;
        }
        index = index + 1;
    }
    return seen_digit;
}

fn tokenize(line: str) -> [str] {
    let mut tokens: [str] = [];
    let mut buffer: [int] = [];
    for code in line.bytes() {
        if code == 40 || code == 41 {
            if buffer.len() > 0 {
                tokens.push(str::from_bytes(buffer));
                buffer = [];
            }
            if code == 40 {
                tokens.push("(");
            } else {
                tokens.push(")");
            }
        } else if code == 32 || code == 9 || code == 10 || code == 13 {
            if buffer.len() > 0 {
                tokens.push(str::from_bytes(buffer));
                buffer = [];
            }
        } else {
            buffer.push(code);
        }
    }
    if buffer.len() > 0 {
        tokens.push(str::from_bytes(buffer));
    }
    return tokens;
}

fn lookup_binding(bindings: &[Binding], name: str) -> Result<f64, str> {
    let mut index = bindings.len() - 1;
    while index >= 0 {
        if bindings[index].name == name {
            return Ok(bindings[index].value);
        }
        index = index - 1;
    }
    return Err("unbound_variable");
}

fn finite_step(value: f64, next_index: int) -> Result<EvalStep, str> {
    if math::is_finite(value) != True {
        return Err("division_by_zero");
    }
    return Ok(EvalStep { value: value, next_index: next_index });
}

fn evaluate_form(tokens: &[str], start_index: int, bindings: &[Binding]) -> Result<EvalStep, str> {
    if start_index >= tokens.len() {
        return Err("syntax_error");
    }
    let token = tokens[start_index];
    let mut cursor = start_index + 1;

    if token == ")" {
        return Err("syntax_error");
    }
    if token != "(" {
        if is_valid_number(token) == True {
            return finite_step(fmt::parse_f64(token), cursor);
        }
        if is_valid_identifier(token) == True {
            match lookup_binding(bindings, token) {
                Ok(v) => { return Ok(EvalStep { value: v, next_index: cursor }); }
                Unknown(m) => { return Err(m); }
                Err(e) => { return Err(e); }
            }
        }
        return Err("syntax_error");
    }

    if cursor >= tokens.len() || tokens[cursor] == ")" {
        return Err("syntax_error");
    }
    let head = tokens[cursor];
    cursor = cursor + 1;

    if head == "let" {
        if cursor >= tokens.len() || is_valid_identifier(tokens[cursor]) != True {
            return Err("syntax_error");
        }
        let name = tokens[cursor];
        cursor = cursor + 1;
        let val_step = evaluate_form(tokens, cursor, bindings);
        match val_step {
            Ok(bound) => {
                let mut inner = bindings.clone();
                inner.push(Binding { name: name, value: bound.value });
                let body_step = evaluate_form(tokens, bound.next_index, &inner);
                match body_step {
                    Ok(body) => {
                        if body.next_index >= tokens.len() || tokens[body.next_index] != ")" {
                            return Err("syntax_error");
                        }
                        return finite_step(body.value, body.next_index + 1);
                    }
                    Unknown(m) => { return Err(m); }
                    Err(e) => { return Err(e); }
                }
            }
            Unknown(m) => { return Err(m); }
            Err(e) => { return Err(e); }
        }
    }

    if head == "call" {
        if cursor >= tokens.len() || is_valid_identifier(tokens[cursor]) != True {
            return Err("syntax_error");
        }
        let fn_name = tokens[cursor];
        cursor = cursor + 1;
        let mut arguments: [f64] = [];
        while cursor < tokens.len() && tokens[cursor] != ")" {
            match evaluate_form(tokens, cursor, bindings) {
                Ok(arg) => {
                    arguments.push(arg.value);
                    cursor = arg.next_index;
                }
                Unknown(m) => { return Err(m); }
                Err(e) => { return Err(e); }
            }
        }
        if cursor >= tokens.len() || tokens[cursor] != ")" {
            return Err("syntax_error");
        }
        cursor = cursor + 1;

        if fn_name == "abs" {
            if arguments.len() != 1 { return Err("arity_mismatch"); }
            return finite_step(math::abs(arguments[0]), cursor);
        }
        if fn_name == "min" {
            if arguments.len() != 2 { return Err("arity_mismatch"); }
            let chosen = if arguments[0] < arguments[1] { arguments[0] } else { arguments[1] };
            return finite_step(chosen, cursor);
        }
        if fn_name == "max" {
            if arguments.len() != 2 { return Err("arity_mismatch"); }
            let chosen = if arguments[0] > arguments[1] { arguments[0] } else { arguments[1] };
            return finite_step(chosen, cursor);
        }
        if fn_name == "pow" {
            if arguments.len() != 2 { return Err("arity_mismatch"); }
            return finite_step(math::pow(arguments[0], arguments[1]), cursor);
        }
        if fn_name == "clamp" {
            if arguments.len() != 3 { return Err("arity_mismatch"); }
            let raised = if arguments[0] > arguments[1] { arguments[0] } else { arguments[1] };
            let clamped = if raised < arguments[2] { raised } else { arguments[2] };
            return finite_step(clamped, cursor);
        }
        return Err("unknown_function");
    }

    if head != "neg" && head != "+" && head != "-" && head != "*" && head != "/" {
        return Err("syntax_error");
    }

    let mut operands: [f64] = [];
    while cursor < tokens.len() && tokens[cursor] != ")" {
        match evaluate_form(tokens, cursor, bindings) {
            Ok(op) => {
                operands.push(op.value);
                cursor = op.next_index;
            }
            Unknown(m) => { return Err(m); }
            Err(e) => { return Err(e); }
        }
    }
    if cursor >= tokens.len() || tokens[cursor] != ")" {
        return Err("syntax_error");
    }
    cursor = cursor + 1;

    if head == "neg" {
        if operands.len() != 1 { return Err("arity_mismatch"); }
        return finite_step(-operands[0], cursor);
    }
    if operands.len() != 2 {
        return Err("arity_mismatch");
    }
    if head == "+" { return finite_step(operands[0] + operands[1], cursor); }
    if head == "-" { return finite_step(operands[0] - operands[1], cursor); }
    if head == "*" { return finite_step(operands[0] * operands[1], cursor); }
    if operands[1] == 0.0 { return Err("division_by_zero"); }
    return finite_step(operands[0] / operands[1], cursor);
}

fn evaluate_line(line: str) -> str {
    let tokens = tokenize(line);
    if tokens.len() == 0 {
        return "error syntax_error";
    }
    let empty: [Binding] = [];
    match evaluate_form(&tokens, 0, &empty) {
        Ok(step) => {
            if step.next_index != tokens.len() {
                return "error syntax_error";
            }
            let normalized = if step.value == 0.0 { 0.0 } else { step.value };
            return "ok " + fmt::fixed(normalized, 6);
        }
        Unknown(m) => { return "error " + m; }
        Err(e) => { return "error " + e; }
    }
}
