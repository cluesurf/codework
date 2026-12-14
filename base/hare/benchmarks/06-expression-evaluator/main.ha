use bytes;
use fmt;
use io;
use math;
use os;
use strconv;
use strings;

type expr_kind = enum {
	NUM,
	VAR,
	NEG,
	BIN,
	LET,
	CALL,
};

type bin_op = enum {
	ADD,
	SUB,
	MUL,
	DIV,
};

type eval_err = enum {
	NONE,
	SYNTAX,
	UNBOUND_VAR,
	UNKNOWN_FN,
	ARITY,
	DIV_ZERO,
};

fn error_tag(err: eval_err) str = {
	switch (err) {
	case eval_err::SYNTAX =>
		return "syntax_error";
	case eval_err::UNBOUND_VAR =>
		return "unbound_variable";
	case eval_err::UNKNOWN_FN =>
		return "unknown_function";
	case eval_err::ARITY =>
		return "arity_mismatch";
	case eval_err::DIV_ZERO =>
		return "division_by_zero";
	case =>
		return "syntax_error";
	};
};

type expr = struct {
	kind: expr_kind,
	num: f64,
	name: str,
	op: bin_op,
	left: nullable *expr,
	right: nullable *expr,
	args: []*expr,
};

fn alloc_expr(kind: expr_kind) *expr = {
	return alloc(expr {
		kind = kind,
		num = 0.0,
		name = "",
		op = bin_op::ADD,
		left = null,
		right = null,
		args = [],
	})!;
};

fn free_expr(e: nullable *expr) void = {
	match (e) {
	case null =>
		return;
	case let p: *expr =>
		free_expr(p.left);
		free_expr(p.right);
		for (let i = 0z; i < len(p.args); i += 1) {
			free_expr(p.args[i]);
		};
		free(p.args);
		free(p);
	};
};

fn is_space_byte(b: u8) bool = {
	return b == 0x20u8 || b == 0x09u8 || b == 0x0Au8 || b == 0x0Du8 || b == 0x0Bu8 || b == 0x0Cu8;
};

fn is_ident(s: []u8) bool = {
	if (len(s) == 0) {
		return false;
	};
	const f = s[0];
	const f_ok = (f >= 0x41u8 && f <= 0x5Au8) || (f >= 0x61u8 && f <= 0x7Au8) || f == 0x5Fu8;
	if (!f_ok) {
		return false;
	};
	for (let i = 1z; i < len(s); i += 1) {
		const c = s[i];
		const ok = (c >= 0x41u8 && c <= 0x5Au8) || (c >= 0x61u8 && c <= 0x7Au8) || (c >= 0x30u8 && c <= 0x39u8) || c == 0x5Fu8;
		if (!ok) {
			return false;
		};
	};
	return true;
};

fn is_number(s: []u8) bool = {
	if (len(s) == 0) {
		return false;
	};
	let i = 0z;
	if (s[0] == 0x2Du8) {
		i = 1;
		if (i >= len(s)) {
			return false;
		};
	};
	let int_digits = 0z;
	for (i < len(s) && s[i] >= 0x30u8 && s[i] <= 0x39u8) {
		int_digits += 1;
		i += 1;
	};
	if (int_digits == 0) {
		return false;
	};
	if (i == len(s)) {
		return true;
	};
	if (s[i] != 0x2Eu8) {
		return false;
	};
	i += 1;
	let frac_digits = 0z;
	for (i < len(s) && s[i] >= 0x30u8 && s[i] <= 0x39u8) {
		frac_digits += 1;
		i += 1;
	};
	return frac_digits > 0 && i == len(s);
};

fn tokenize(line: []u8, out: *[][]u8) void = {
	let i = 0z;
	for (i < len(line)) {
		const ch = line[i];
		if (is_space_byte(ch)) {
			i += 1;
			continue;
		};
		if (ch == 0x28u8 || ch == 0x29u8) {
			append(*out, line[i..i + 1])!;
			i += 1;
			continue;
		};
		const start = i;
		for (i < len(line)) {
			const c = line[i];
			if (is_space_byte(c) || c == 0x28u8 || c == 0x29u8) {
				break;
			};
			i += 1;
		};
		append(*out, line[start..i])!;
	};
};

type parser = struct {
	tokens: [][]u8,
	pos: size,
};

fn tok_eq_str(tok: []u8, lit: str) bool = {
	return bytes::equal(tok, strings::toutf8(lit));
};

fn parse_expr(p: *parser, err: *eval_err) nullable *expr = {
	if (p.pos >= len(p.tokens)) {
		*err = eval_err::SYNTAX;
		return null;
	};
	const tok = p.tokens[p.pos];
	p.pos += 1;

	if (tok_eq_str(tok, ")")) {
		*err = eval_err::SYNTAX;
		return null;
	};

	if (!tok_eq_str(tok, "(")) {
		if (is_number(tok)) {
			const s = match (strings::fromutf8(tok)) {
			case let v: str =>
				yield v;
			case =>
				*err = eval_err::SYNTAX;
				return null;
			};
			const v = match (strconv::stof64(s)) {
			case let x: f64 =>
				yield x;
			case =>
				*err = eval_err::SYNTAX;
				return null;
			};
			let e = alloc_expr(expr_kind::NUM);
			e.num = v;
			return e;
		};
		if (is_ident(tok)) {
			const s = match (strings::fromutf8(tok)) {
			case let v: str =>
				yield v;
			case =>
				*err = eval_err::SYNTAX;
				return null;
			};
			let e = alloc_expr(expr_kind::VAR);
			e.name = s;
			return e;
		};
		*err = eval_err::SYNTAX;
		return null;
	};

	if (p.pos >= len(p.tokens) || tok_eq_str(p.tokens[p.pos], ")")) {
		*err = eval_err::SYNTAX;
		return null;
	};
	const head = p.tokens[p.pos];
	p.pos += 1;

	if (tok_eq_str(head, "let")) {
		if (p.pos >= len(p.tokens)) {
			*err = eval_err::SYNTAX;
			return null;
		};
		const name_tok = p.tokens[p.pos];
		p.pos += 1;
		if (!is_ident(name_tok)) {
			*err = eval_err::SYNTAX;
			return null;
		};
		const name_str = strings::fromutf8(name_tok)!;
		const val = match (parse_expr(p, err)) {
		case null =>
			return null;
		case let v: *expr =>
			yield v;
		};
		const body = match (parse_expr(p, err)) {
		case null =>
			free_expr(val);
			return null;
		case let b: *expr =>
			yield b;
		};
		if (p.pos >= len(p.tokens) || !tok_eq_str(p.tokens[p.pos], ")")) {
			free_expr(val);
			free_expr(body);
			*err = eval_err::SYNTAX;
			return null;
		};
		p.pos += 1;
		let e = alloc_expr(expr_kind::LET);
		e.name = name_str;
		e.left = val;
		e.right = body;
		return e;
	};

	if (tok_eq_str(head, "call")) {
		if (p.pos >= len(p.tokens)) {
			*err = eval_err::SYNTAX;
			return null;
		};
		const name_tok = p.tokens[p.pos];
		p.pos += 1;
		if (!is_ident(name_tok)) {
			*err = eval_err::SYNTAX;
			return null;
		};
		const name_str = strings::fromutf8(name_tok)!;
		let args: []*expr = [];
		for (p.pos < len(p.tokens) && !tok_eq_str(p.tokens[p.pos], ")")) {
			const arg = match (parse_expr(p, err)) {
			case null =>
				for (let i = 0z; i < len(args); i += 1) {
					free_expr(args[i]);
				};
				free(args);
				return null;
			case let a: *expr =>
				yield a;
			};
			append(args, arg)!;
		};
		if (p.pos >= len(p.tokens) || !tok_eq_str(p.tokens[p.pos], ")")) {
			for (let i = 0z; i < len(args); i += 1) {
				free_expr(args[i]);
			};
			free(args);
			*err = eval_err::SYNTAX;
			return null;
		};
		p.pos += 1;
		let e = alloc_expr(expr_kind::CALL);
		e.name = name_str;
		e.args = args;
		return e;
	};

	const is_neg = tok_eq_str(head, "neg");
	const is_add = tok_eq_str(head, "+");
	const is_sub = tok_eq_str(head, "-");
	const is_mul = tok_eq_str(head, "*");
	const is_div = tok_eq_str(head, "/");

	if (is_neg || is_add || is_sub || is_mul || is_div) {
		let args: []*expr = [];
		for (p.pos < len(p.tokens) && !tok_eq_str(p.tokens[p.pos], ")")) {
			const arg = match (parse_expr(p, err)) {
			case null =>
				for (let i = 0z; i < len(args); i += 1) {
					free_expr(args[i]);
				};
				free(args);
				return null;
			case let a: *expr =>
				yield a;
			};
			append(args, arg)!;
		};
		if (p.pos >= len(p.tokens) || !tok_eq_str(p.tokens[p.pos], ")")) {
			for (let i = 0z; i < len(args); i += 1) {
				free_expr(args[i]);
			};
			free(args);
			*err = eval_err::SYNTAX;
			return null;
		};
		p.pos += 1;

		if (is_neg) {
			if (len(args) != 1) {
				for (let i = 0z; i < len(args); i += 1) {
					free_expr(args[i]);
				};
				free(args);
				*err = eval_err::ARITY;
				return null;
			};
			let e = alloc_expr(expr_kind::NEG);
			e.left = args[0];
			free(args);
			return e;
		};

		if (len(args) != 2) {
			for (let i = 0z; i < len(args); i += 1) {
				free_expr(args[i]);
			};
			free(args);
			*err = eval_err::ARITY;
			return null;
		};
		let e = alloc_expr(expr_kind::BIN);
		e.op = if (is_add) bin_op::ADD
			else if (is_sub) bin_op::SUB
			else if (is_mul) bin_op::MUL
			else bin_op::DIV;
		e.left = args[0];
		e.right = args[1];
		free(args);
		return e;
	};

	*err = eval_err::SYNTAX;
	return null;
};

type binding = struct {
	name: str,
	value: f64,
};

fn env_lookup(env: []binding, name: str) (f64 | void) = {
	for (let i = len(env); i > 0; i -= 1) {
		if (env[i - 1].name == name) {
			return env[i - 1].value;
		};
	};
	return void;
};

fn is_finite(x: f64) bool = {
	return !math::isnan(x) && !math::isinf(x);
};

fn fmin64(a: f64, b: f64) f64 = {
	return if (a < b) a else b;
};

fn fmax64(a: f64, b: f64) f64 = {
	return if (a > b) a else b;
};

fn eval_expr(e: *expr, env: *[]binding, err: *eval_err) f64 = {
	switch (e.kind) {
	case expr_kind::NUM =>
		return e.num;
	case expr_kind::VAR =>
		match (env_lookup(*env, e.name)) {
		case let v: f64 =>
			return v;
		case void =>
			*err = eval_err::UNBOUND_VAR;
			return 0.0;
		};
	case expr_kind::NEG =>
		const v = eval_expr(e.left as *expr, env, err);
		if (*err != eval_err::NONE) {
			return 0.0;
		};
		const out = -v;
		if (!is_finite(out)) {
			*err = eval_err::DIV_ZERO;
			return 0.0;
		};
		return out;
	case expr_kind::BIN =>
		const l = eval_expr(e.left as *expr, env, err);
		if (*err != eval_err::NONE) {
			return 0.0;
		};
		const r = eval_expr(e.right as *expr, env, err);
		if (*err != eval_err::NONE) {
			return 0.0;
		};
		let out = 0.0;
		switch (e.op) {
		case bin_op::ADD =>
			out = l + r;
		case bin_op::SUB =>
			out = l - r;
		case bin_op::MUL =>
			out = l * r;
		case bin_op::DIV =>
			if (r == 0.0) {
				*err = eval_err::DIV_ZERO;
				return 0.0;
			};
			out = l / r;
		};
		if (!is_finite(out)) {
			*err = eval_err::DIV_ZERO;
			return 0.0;
		};
		return out;
	case expr_kind::LET =>
		const val = eval_expr(e.left as *expr, env, err);
		if (*err != eval_err::NONE) {
			return 0.0;
		};
		append(*env, binding { name = e.name, value = val })!;
		const res = eval_expr(e.right as *expr, env, err);
		*env = (*env)[..len(*env) - 1];
		return res;
	case expr_kind::CALL =>
		let expected = 0z;
		let fn_id = -1;
		if (e.name == "abs") {
			expected = 1;
			fn_id = 0;
		} else if (e.name == "min") {
			expected = 2;
			fn_id = 1;
		} else if (e.name == "max") {
			expected = 2;
			fn_id = 2;
		} else if (e.name == "pow") {
			expected = 2;
			fn_id = 3;
		} else if (e.name == "clamp") {
			expected = 3;
			fn_id = 4;
		} else {
			*err = eval_err::UNKNOWN_FN;
			return 0.0;
		};
		if (len(e.args) != expected) {
			*err = eval_err::ARITY;
			return 0.0;
		};
		let vals: [3]f64 = [0.0, 0.0, 0.0];
		for (let i = 0z; i < expected; i += 1) {
			vals[i] = eval_expr(e.args[i], env, err);
			if (*err != eval_err::NONE) {
				return 0.0;
			};
		};
		let out = 0.0;
		if (fn_id == 0) {
			out = math::absf64(vals[0]);
		} else if (fn_id == 1) {
			out = fmin64(vals[0], vals[1]);
		} else if (fn_id == 2) {
			out = fmax64(vals[0], vals[1]);
		} else if (fn_id == 3) {
			out = math::powf64(vals[0], vals[1]);
		} else {
			out = fmin64(fmax64(vals[0], vals[1]), vals[2]);
		};
		if (!is_finite(out)) {
			*err = eval_err::DIV_ZERO;
			return 0.0;
		};
		return out;
	};
};

export fn main() void = {
	if (len(os::args) < 2) {
		fmt::errorln("Usage: program <input_file>")!;
		os::exit(1);
	};

	const fh = match (os::open(os::args[1])) {
	case let f: io::file =>
		yield f;
	case =>
		fmt::errorfln("Failed to open {}", os::args[1])!;
		os::exit(1);
	};
	const content = io::drain(fh)!;
	io::close(fh)!;
	defer free(content);

	let env: []binding = [];
	defer free(env);

	let i = 0z;
	const n = len(content);
	for (i < n) {
		let line_start = i;
		for (i < n && content[i] != 0x0Au8) {
			i += 1;
		};
		let line_end = i;
		if (i < n && content[i] == 0x0Au8) {
			i += 1;
		};
		for (line_start < line_end && is_space_byte(content[line_start])) {
			line_start += 1;
		};
		for (line_end > line_start && is_space_byte(content[line_end - 1])) {
			line_end -= 1;
		};
		if (line_start == line_end || content[line_start] == 0x23u8) {
			continue;
		};

		let tokens: [][]u8 = [];
		tokenize(content[line_start..line_end], &tokens);
		let p = parser { tokens = tokens, pos = 0 };
		let err = eval_err::NONE;
		let root = parse_expr(&p, &err);
		if (root != null && p.pos != len(p.tokens)) {
			free_expr(root);
			root = null;
			err = eval_err::SYNTAX;
		};

		match (root) {
		case null =>
			fmt::printfln("error {}", error_tag(err))!;
		case let ex: *expr =>
			if (err == eval_err::NONE) {
				env = env[..0];
				const val = eval_expr(ex, &env, &err);
				if (err == eval_err::NONE) {
					const norm = if (math::absf64(val) < 1e-12) 0.0 else val;
					fmt::printfln("ok {:.6f}", norm)!;
				} else {
					fmt::printfln("error {}", error_tag(err))!;
				};
			} else {
				fmt::printfln("error {}", error_tag(err))!;
			};
			free_expr(ex);
		};
		free(tokens);
	};
};
