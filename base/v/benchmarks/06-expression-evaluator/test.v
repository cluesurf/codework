module main

import math
import os

enum ExprKind {
	num
	variable
	neg
	bin
	let_bind
	call
}

enum BinOp {
	add
	sub
	mul
	div
}

enum EvalErr {
	ok
	syntax_error
	unbound_variable
	unknown_function
	arity_mismatch
	division_by_zero
}

fn error_tag(err EvalErr) string {
	return match err {
		.ok { 'syntax_error' }
		.syntax_error { 'syntax_error' }
		.unbound_variable { 'unbound_variable' }
		.unknown_function { 'unknown_function' }
		.arity_mismatch { 'arity_mismatch' }
		.division_by_zero { 'division_by_zero' }
	}
}

struct Expr {
	kind  ExprKind
	num   f64
	name  string
	op    BinOp
	left  &Expr = unsafe { nil }
	right &Expr = unsafe { nil }
	args  []&Expr
}

fn is_ws(c u8) bool {
	return c == ` ` || c == `\t` || c == `\n` || c == `\r` || c == `\v` || c == `\f`
}

fn tokenize_line(line string) []string {
	mut tokens := []string{}
	mut i := 0
	for i < line.len {
		ch := line[i]
		if is_ws(ch) {
			i++
			continue
		}
		if ch == `(` || ch == `)` {
			tokens << line[i..i + 1]
			i++
			continue
		}
		start := i
		for i < line.len && !is_ws(line[i]) && line[i] != `(` && line[i] != `)` {
			i++
		}
		tokens << line[start..i]
	}
	return tokens
}

fn is_ident_token(tok string) bool {
	if tok.len == 0 {
		return false
	}
	first := tok[0]
	if !((first >= `A` && first <= `Z`) || (first >= `a` && first <= `z`) || first == `_`) {
		return false
	}
	for i in 1 .. tok.len {
		c := tok[i]
		ok := (c >= `A` && c <= `Z`) || (c >= `a` && c <= `z`) || (c >= `0` && c <= `9`) || c == `_`
		if !ok {
			return false
		}
	}
	return true
}

fn is_number_token(tok string) bool {
	if tok.len == 0 {
		return false
	}
	mut i := 0
	if tok[0] == `-` {
		i = 1
		if i >= tok.len {
			return false
		}
	}
	mut int_digits := 0
	for i < tok.len && tok[i] >= `0` && tok[i] <= `9` {
		int_digits++
		i++
	}
	if int_digits == 0 {
		return false
	}
	if i == tok.len {
		return true
	}
	if tok[i] != `.` {
		return false
	}
	i++
	mut frac_digits := 0
	for i < tok.len && tok[i] >= `0` && tok[i] <= `9` {
		frac_digits++
		i++
	}
	return frac_digits > 0 && i == tok.len
}

struct Parser {
	tokens []string
mut:
	pos int
}

fn (mut p Parser) parse_expr(mut err []EvalErr) &Expr {
	if p.pos >= p.tokens.len {
		err[0] = .syntax_error
		return unsafe { nil }
	}
	tok := p.tokens[p.pos]
	p.pos++
	if tok == ')' {
		err[0] = .syntax_error
		return unsafe { nil }
	}
	if tok != '(' {
		if is_number_token(tok) {
			return &Expr{
				kind: .num
				num: tok.f64()
			}
		}
		if is_ident_token(tok) {
			return &Expr{
				kind: .variable
				name: tok
			}
		}
		err[0] = .syntax_error
		return unsafe { nil }
	}

	if p.pos >= p.tokens.len || p.tokens[p.pos] == ')' {
		err[0] = .syntax_error
		return unsafe { nil }
	}
	head := p.tokens[p.pos]
	p.pos++

	if head == 'let' {
		if p.pos >= p.tokens.len {
			err[0] = .syntax_error
			return unsafe { nil }
		}
		name := p.tokens[p.pos]
		p.pos++
		if !is_ident_token(name) {
			err[0] = .syntax_error
			return unsafe { nil }
		}
		val_expr := p.parse_expr(mut err)
		if unsafe { val_expr == nil } {
			return unsafe { nil }
		}
		body_expr := p.parse_expr(mut err)
		if unsafe { body_expr == nil } {
			return unsafe { nil }
		}
		if p.pos >= p.tokens.len || p.tokens[p.pos] != ')' {
			err[0] = .syntax_error
			return unsafe { nil }
		}
		p.pos++
		return &Expr{
			kind: .let_bind
			name: name
			left: val_expr
			right: body_expr
		}
	}

	if head == 'call' {
		if p.pos >= p.tokens.len {
			err[0] = .syntax_error
			return unsafe { nil }
		}
		name := p.tokens[p.pos]
		p.pos++
		if !is_ident_token(name) {
			err[0] = .syntax_error
			return unsafe { nil }
		}
		mut args := []&Expr{}
		for p.pos < p.tokens.len && p.tokens[p.pos] != ')' {
			arg := p.parse_expr(mut err)
			if unsafe { arg == nil } {
				return unsafe { nil }
			}
			args << arg
		}
		if p.pos >= p.tokens.len || p.tokens[p.pos] != ')' {
			err[0] = .syntax_error
			return unsafe { nil }
		}
		p.pos++
		return &Expr{
			kind: .call
			name: name
			args: args
		}
	}

	if head == 'neg' || head == '+' || head == '-' || head == '*' || head == '/' {
		mut args := []&Expr{}
		for p.pos < p.tokens.len && p.tokens[p.pos] != ')' {
			arg := p.parse_expr(mut err)
			if unsafe { arg == nil } {
				return unsafe { nil }
			}
			args << arg
		}
		if p.pos >= p.tokens.len || p.tokens[p.pos] != ')' {
			err[0] = .syntax_error
			return unsafe { nil }
		}
		p.pos++
		if head == 'neg' {
			if args.len != 1 {
				err[0] = .arity_mismatch
				return unsafe { nil }
			}
			return &Expr{
				kind: .neg
				left: args[0]
			}
		}
		if args.len != 2 {
			err[0] = .arity_mismatch
			return unsafe { nil }
		}
		op := match head {
			'+' { BinOp.add }
			'-' { BinOp.sub }
			'*' { BinOp.mul }
			else { BinOp.div }
		}
		return &Expr{
			kind: .bin
			op: op
			left: args[0]
			right: args[1]
		}
	}

	err[0] = .syntax_error
	return unsafe { nil }
}

struct Binding {
	name  string
	value f64
}

fn env_lookup(env []Binding, name string) ?f64 {
	mut i := env.len
	for i > 0 {
		i--
		if env[i].name == name {
			return env[i].value
		}
	}
	return none
}

fn eval_expr(expr &Expr, mut env []Binding, mut err []EvalErr) f64 {
	match expr.kind {
		.num {
			return expr.num
		}
		.variable {
			if val := env_lookup(env, expr.name) {
				return val
			}
			err[0] = .unbound_variable
			return 0.0
		}
		.neg {
			v := eval_expr(expr.left, mut env, mut err)
			if err[0] != .ok {
				return 0.0
			}
			out_val := -v
			if math.is_nan(out_val) || math.is_inf(out_val, 0) {
				err[0] = .division_by_zero
				return 0.0
			}
			return out_val
		}
		.bin {
			l := eval_expr(expr.left, mut env, mut err)
			if err[0] != .ok {
				return 0.0
			}
			r := eval_expr(expr.right, mut env, mut err)
			if err[0] != .ok {
				return 0.0
			}
			mut out_val := 0.0
			match expr.op {
				.add { out_val = l + r }
				.sub { out_val = l - r }
				.mul { out_val = l * r }
				.div {
					if r == 0.0 {
						err[0] = .division_by_zero
						return 0.0
					}
					out_val = l / r
				}
			}
			if math.is_nan(out_val) || math.is_inf(out_val, 0) {
				err[0] = .division_by_zero
				return 0.0
			}
			return out_val
		}
		.let_bind {
			val := eval_expr(expr.left, mut env, mut err)
			if err[0] != .ok {
				return 0.0
			}
			prev_len := env.len
			env << Binding{
				name: expr.name
				value: val
			}
			res := eval_expr(expr.right, mut env, mut err)
			env.trim(prev_len)
			return res
		}
		.call {
			mut expected := 0
			mut fn_id := -1
			if expr.name == 'abs' {
				expected = 1
				fn_id = 0
			} else if expr.name == 'min' {
				expected = 2
				fn_id = 1
			} else if expr.name == 'max' {
				expected = 2
				fn_id = 2
			} else if expr.name == 'pow' {
				expected = 2
				fn_id = 3
			} else if expr.name == 'clamp' {
				expected = 3
				fn_id = 4
			} else {
				err[0] = .unknown_function
				return 0.0
			}
			if expr.args.len != expected {
				err[0] = .arity_mismatch
				return 0.0
			}
			mut vals := [0.0, 0.0, 0.0]
			for i in 0 .. expected {
				vals[i] = eval_expr(expr.args[i], mut env, mut err)
				if err[0] != .ok {
					return 0.0
				}
			}
			mut out_val := 0.0
			if fn_id == 0 {
				out_val = math.abs(vals[0])
			} else if fn_id == 1 {
				out_val = math.min(vals[0], vals[1])
			} else if fn_id == 2 {
				out_val = math.max(vals[0], vals[1])
			} else if fn_id == 3 {
				out_val = math.pow(vals[0], vals[1])
			} else {
				out_val = math.min(math.max(vals[0], vals[1]), vals[2])
			}
			if math.is_nan(out_val) || math.is_inf(out_val, 0) {
				err[0] = .division_by_zero
				return 0.0
			}
			return out_val
		}
	}
}

fn evaluate_content(content string) []string {
	mut env := []Binding{}
	mut err := [EvalErr.ok]
	mut output := []string{}

	for raw_line in content.split_into_lines() {
		line := raw_line.trim_space()
		if line.len == 0 || line[0] == `#` {
			continue
		}

		tokens := tokenize_line(line)
		mut parser := Parser{
			tokens: tokens
			pos: 0
		}
		err[0] = .ok
		mut expr := parser.parse_expr(mut err)
		if unsafe { expr != nil } && parser.pos != parser.tokens.len {
			expr = unsafe { nil }
			err[0] = .syntax_error
		}

		if unsafe { expr != nil } && err[0] == .ok {
			env.clear()
			val := eval_expr(expr, mut env, mut err)
			if err[0] == .ok {
				normalized := if math.abs(val) < 1e-12 { 0.0 } else { val }
				output << 'ok ${normalized:.6f}'
			} else {
				output << 'error ${error_tag(err[0])}'
			}
		} else {
			output << 'error ${error_tag(err[0])}'
		}
	}

	return output
}

fn main() {
	if os.args.len < 2 {
		eprintln('Usage: program <input_file>')
		exit(1)
	}

	content := os.read_file(os.args[1]) or {
		eprintln('Failed to open ${os.args[1]}')
		exit(1)
	}

	for line in evaluate_content(content) {
		println(line)
	}
}
