use std::env;
use std::fs;
use std::io::{self, BufWriter, Write};
use std::process;

#[derive(Clone, Copy)]
enum BinOp {
    Add,
    Sub,
    Mul,
    Div,
}

enum Expr {
    Num(f64),
    Var(String),
    Neg(Box<Expr>),
    Bin(BinOp, Box<Expr>, Box<Expr>),
    Let {
        name: String,
        value: Box<Expr>,
        body: Box<Expr>,
    },
    Call {
        name: String,
        args: Vec<Expr>,
    },
}

enum EvalError {
    SyntaxError,
    UnboundVariable,
    UnknownFunction,
    ArityMismatch,
    DivisionByZero,
}

impl EvalError {
    fn tag(&self) -> &'static str {
        match self {
            EvalError::SyntaxError => "syntax_error",
            EvalError::UnboundVariable => "unbound_variable",
            EvalError::UnknownFunction => "unknown_function",
            EvalError::ArityMismatch => "arity_mismatch",
            EvalError::DivisionByZero => "division_by_zero",
        }
    }
}

fn tokenize(source: &str) -> Vec<&str> {
    let mut tokens = Vec::new();
    let mut iter = source.char_indices().peekable();
    while let Some((idx, ch)) = iter.next() {
        if ch.is_whitespace() {
            continue;
        }
        if ch == '(' || ch == ')' {
            tokens.push(&source[idx..idx + ch.len_utf8()]);
            continue;
        }
        let start = idx;
        let mut end = idx + ch.len_utf8();
        while let Some(&(next_idx, next_ch)) = iter.peek() {
            if next_ch.is_whitespace() || next_ch == '(' || next_ch == ')' {
                break;
            }
            end = next_idx + next_ch.len_utf8();
            iter.next();
        }
        tokens.push(&source[start..end]);
    }
    tokens
}

fn is_ident(tok: &str) -> bool {
    let bytes = tok.as_bytes();
    if bytes.is_empty() {
        return false;
    }
    let first = bytes[0];
    if !(first.is_ascii_alphabetic() || first == b'_') {
        return false;
    }
    bytes[1..]
        .iter()
        .all(|&b| b.is_ascii_alphanumeric() || b == b'_')
}

fn is_number(tok: &str) -> bool {
    let s = tok.strip_prefix('-').unwrap_or(tok);
    if s.is_empty() {
        return false;
    }
    match s.split_once('.') {
        Some((int_part, frac_part)) => {
            !int_part.is_empty()
                && !frac_part.is_empty()
                && int_part.bytes().all(|b| b.is_ascii_digit())
                && frac_part.bytes().all(|b| b.is_ascii_digit())
        }
        None => s.bytes().all(|b| b.is_ascii_digit()),
    }
}

struct Parser<'a> {
    tokens: Vec<&'a str>,
    pos: usize,
}

impl<'a> Parser<'a> {
    fn parse_expr(&mut self) -> Result<Expr, EvalError> {
        if self.pos >= self.tokens.len() {
            return Err(EvalError::SyntaxError);
        }
        let tok = self.tokens[self.pos];
        self.pos += 1;

        if tok == ")" {
            return Err(EvalError::SyntaxError);
        }
        if tok != "(" {
            if is_number(tok) {
                let value = tok.parse::<f64>().map_err(|_| EvalError::SyntaxError)?;
                return Ok(Expr::Num(value));
            }
            if is_ident(tok) {
                return Ok(Expr::Var(tok.to_string()));
            }
            return Err(EvalError::SyntaxError);
        }

        if self.pos >= self.tokens.len() || self.tokens[self.pos] == ")" {
            return Err(EvalError::SyntaxError);
        }
        let head = self.tokens[self.pos];
        self.pos += 1;

        if head == "let" {
            if self.pos >= self.tokens.len() {
                return Err(EvalError::SyntaxError);
            }
            let name = self.tokens[self.pos];
            self.pos += 1;
            if !is_ident(name) {
                return Err(EvalError::SyntaxError);
            }
            let value = self.parse_expr()?;
            let body = self.parse_expr()?;
            if self.pos >= self.tokens.len() || self.tokens[self.pos] != ")" {
                return Err(EvalError::SyntaxError);
            }
            self.pos += 1;
            return Ok(Expr::Let {
                name: name.to_string(),
                value: Box::new(value),
                body: Box::new(body),
            });
        }

        if head == "call" {
            if self.pos >= self.tokens.len() {
                return Err(EvalError::SyntaxError);
            }
            let name = self.tokens[self.pos];
            self.pos += 1;
            if !is_ident(name) {
                return Err(EvalError::SyntaxError);
            }
            let mut args = Vec::new();
            while self.pos < self.tokens.len() && self.tokens[self.pos] != ")" {
                args.push(self.parse_expr()?);
            }
            if self.pos >= self.tokens.len() || self.tokens[self.pos] != ")" {
                return Err(EvalError::SyntaxError);
            }
            self.pos += 1;
            return Ok(Expr::Call {
                name: name.to_string(),
                args,
            });
        }

        if matches!(head, "neg" | "+" | "-" | "*" | "/") {
            let mut args = Vec::new();
            while self.pos < self.tokens.len() && self.tokens[self.pos] != ")" {
                args.push(self.parse_expr()?);
            }
            if self.pos >= self.tokens.len() || self.tokens[self.pos] != ")" {
                return Err(EvalError::SyntaxError);
            }
            self.pos += 1;
            if head == "neg" {
                if args.len() != 1 {
                    return Err(EvalError::ArityMismatch);
                }
                return Ok(Expr::Neg(Box::new(args.pop().unwrap())));
            }
            if args.len() != 2 {
                return Err(EvalError::ArityMismatch);
            }
            let right = args.pop().unwrap();
            let left = args.pop().unwrap();
            let op = match head {
                "+" => BinOp::Add,
                "-" => BinOp::Sub,
                "*" => BinOp::Mul,
                "/" => BinOp::Div,
                _ => unreachable!(),
            };
            return Ok(Expr::Bin(op, Box::new(left), Box::new(right)));
        }

        Err(EvalError::SyntaxError)
    }
}

fn parse_line(line: &str) -> Result<Expr, EvalError> {
    let mut parser = Parser {
        tokens: tokenize(line),
        pos: 0,
    };
    let expr = parser.parse_expr()?;
    if parser.pos != parser.tokens.len() {
        return Err(EvalError::SyntaxError);
    }
    Ok(expr)
}

fn eval(expr: &Expr, env: &mut Vec<(String, f64)>) -> Result<f64, EvalError> {
    match expr {
        Expr::Num(v) => Ok(*v),
        Expr::Var(name) => env
            .iter()
            .rev()
            .find(|(k, _)| k == name)
            .map(|(_, v)| *v)
            .ok_or(EvalError::UnboundVariable),
        Expr::Neg(inner) => {
            let v = -eval(inner, env)?;
            if !v.is_finite() {
                return Err(EvalError::DivisionByZero);
            }
            Ok(v)
        }
        Expr::Bin(op, left, right) => {
            let l = eval(left, env)?;
            let r = eval(right, env)?;
            let out = match op {
                BinOp::Add => l + r,
                BinOp::Sub => l - r,
                BinOp::Mul => l * r,
                BinOp::Div => {
                    if r == 0.0 {
                        return Err(EvalError::DivisionByZero);
                    }
                    l / r
                }
            };
            if !out.is_finite() {
                return Err(EvalError::DivisionByZero);
            }
            Ok(out)
        }
        Expr::Let { name, value, body } => {
            let v = eval(value, env)?;
            env.push((name.clone(), v));
            let res = eval(body, env);
            env.pop();
            res
        }
        Expr::Call { name, args } => {
            let expected = match name.as_str() {
                "abs" => 1,
                "min" | "max" | "pow" => 2,
                "clamp" => 3,
                _ => return Err(EvalError::UnknownFunction),
            };
            if args.len() != expected {
                return Err(EvalError::ArityMismatch);
            }
            let mut vals = Vec::with_capacity(args.len());
            for arg in args {
                vals.push(eval(arg, env)?);
            }
            let out = match name.as_str() {
                "abs" => vals[0].abs(),
                "min" => vals[0].min(vals[1]),
                "max" => vals[0].max(vals[1]),
                "pow" => vals[0].powf(vals[1]),
                "clamp" => vals[0].max(vals[1]).min(vals[2]),
                _ => unreachable!(),
            };
            if !out.is_finite() {
                return Err(EvalError::DivisionByZero);
            }
            Ok(out)
        }
    }
}

fn main() {
    let file_path = match env::args().nth(1) {
        Some(p) => p,
        None => {
            eprintln!("Usage: program <input_file>");
            process::exit(1);
        }
    };

    let content = fs::read_to_string(&file_path).unwrap_or_else(|e| {
        eprintln!("Failed to read {}: {}", file_path, e);
        process::exit(1);
    });

    let stdout = io::stdout();
    let mut out = BufWriter::new(stdout.lock());
    let mut env_stack: Vec<(String, f64)> = Vec::new();

    for raw in content.lines() {
        let line = raw.trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        env_stack.clear();
        match parse_line(line).and_then(|expr| eval(&expr, &mut env_stack)) {
            Ok(val) => {
                let normalized = if val.abs() < 1e-12 { 0.0 } else { val };
                writeln!(out, "ok {:.6}", normalized).unwrap();
            }
            Err(err) => {
                writeln!(out, "error {}", err.tag()).unwrap();
            }
        }
    }
}
