module main;

import std::io;
import std::io::file;
import std::core::mem;
import std::math;
import libc;

enum ExprKind
{
	EXPR_NUM,
	EXPR_VAR,
	EXPR_NEG,
	EXPR_BIN,
	EXPR_LET,
	EXPR_CALL
}

enum BinOp
{
	OP_ADD,
	OP_SUB,
	OP_MUL,
	OP_DIV
}

enum EvalErr
{
	ERR_NONE,
	ERR_SYNTAX,
	ERR_UNBOUND_VAR,
	ERR_UNKNOWN_FN,
	ERR_ARITY,
	ERR_DIV_ZERO
}

fn String error_tag(EvalErr err)
{
	switch (err)
	{
		case ERR_SYNTAX: return "syntax_error";
		case ERR_UNBOUND_VAR: return "unbound_variable";
		case ERR_UNKNOWN_FN: return "unknown_function";
		case ERR_ARITY: return "arity_mismatch";
		case ERR_DIV_ZERO: return "division_by_zero";
		default: return "syntax_error";
	}
}

struct Expr
{
	ExprKind kind;
	double num;
	char* name;
	usz name_len;
	BinOp op;
	Expr* left;
	Expr* right;
	Expr** args;
	usz arg_count;
}

fn Expr* alloc_expr(ExprKind kind)
{
	Expr* e = mem::new(Expr);
	e.kind = kind;
	return e;
}

fn void free_expr(Expr* e)
{
	if (e == null) return;
	if (e.name != null) mem::free(e.name);
	free_expr(e.left);
	free_expr(e.right);
	for (usz i = 0; i < e.arg_count; i++)
	{
		free_expr(e.args[i]);
	}
	if (e.args != null) mem::free(e.args);
	mem::free(e);
}

fn void free_arg_list(Expr** args, usz count)
{
	if (args == null) return;
	for (usz i = 0; i < count; i++)
	{
		free_expr(args[i]);
	}
	mem::free(args);
}

struct Token
{
	char* ptr;
	usz len;
}

struct TokenList
{
	Token* items;
	usz len;
	usz cap;
}

fn void token_push(TokenList* list, char* ptr, usz len)
{
	if (list.len == list.cap)
	{
		usz next_cap = list.cap != 0 ? list.cap * 2 : 32;
		Token* next = mem::alloc_array(Token, next_cap).ptr;
		for (usz i = 0; i < list.len; i++) next[i] = list.items[i];
		if (list.items != null) mem::free(list.items);
		list.items = next;
		list.cap = next_cap;
	}
	list.items[list.len].ptr = ptr;
	list.items[list.len].len = len;
	list.len++;
}

fn bool is_space(char c)
{
	return c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == '\v' || c == '\f';
}

fn void tokenize(char* line, usz len, TokenList* out)
{
	usz i = 0;
	while (i < len)
	{
		char ch = line[i];
		if (is_space(ch))
		{
			i++;
			continue;
		}
		if (ch == '(' || ch == ')')
		{
			token_push(out, line + i, 1);
			i++;
			continue;
		}
		usz start = i;
		while (i < len)
		{
			char c = line[i];
			if (is_space(c) || c == '(' || c == ')') break;
			i++;
		}
		token_push(out, line + start, i - start);
	}
}

fn bool tok_eq(Token t, String lit)
{
	if (t.len != lit.len) return false;
	for (usz i = 0; i < t.len; i++)
	{
		if (t.ptr[i] != lit[i]) return false;
	}
	return true;
}

fn bool str_eq_raw(char* a, usz alen, String lit)
{
	if (alen != lit.len) return false;
	for (usz i = 0; i < alen; i++)
	{
		if (a[i] != lit[i]) return false;
	}
	return true;
}

fn bool is_ident_tok(Token t)
{
	if (t.len == 0) return false;
	char first = t.ptr[0];
	bool f_ok = (first >= 'A' && first <= 'Z') || (first >= 'a' && first <= 'z') || first == '_';
	if (!f_ok) return false;
	for (usz i = 1; i < t.len; i++)
	{
		char c = t.ptr[i];
		bool ok = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_';
		if (!ok) return false;
	}
	return true;
}

fn bool is_number_tok(Token t)
{
	if (t.len == 0) return false;
	usz i = 0;
	if (t.ptr[0] == '-')
	{
		i = 1;
		if (i >= t.len) return false;
	}
	usz int_digits = 0;
	while (i < t.len && t.ptr[i] >= '0' && t.ptr[i] <= '9')
	{
		int_digits++;
		i++;
	}
	if (int_digits == 0) return false;
	if (i == t.len) return true;
	if (t.ptr[i] != '.') return false;
	i++;
	usz frac_digits = 0;
	while (i < t.len && t.ptr[i] >= '0' && t.ptr[i] <= '9')
	{
		frac_digits++;
		i++;
	}
	return frac_digits > 0 && i == t.len;
}

fn char* dup_tok(Token t)
{
	char* s = mem::alloc_array(char, t.len + 1).ptr;
	for (usz i = 0; i < t.len; i++) s[i] = t.ptr[i];
	s[t.len] = '\0';
	return s;
}

struct Parser
{
	Token* tokens;
	usz count;
	usz pos;
}

fn Expr* parse_expr(Parser* p, EvalErr* err)
{
	if (p.pos >= p.count)
	{
		*err = EvalErr.ERR_SYNTAX;
		return null;
	}
	Token tok = p.tokens[p.pos++];
	if (tok_eq(tok, ")"))
	{
		*err = EvalErr.ERR_SYNTAX;
		return null;
	}
	if (!tok_eq(tok, "("))
	{
		if (is_number_tok(tok))
		{
			char* num_str = dup_tok(tok);
			char* endp = null;
			double v = libc::strtod(num_str, &endp);
			bool bad = (endp != num_str + tok.len);
			mem::free(num_str);
			if (bad)
			{
				*err = EvalErr.ERR_SYNTAX;
				return null;
			}
			Expr* e = alloc_expr(ExprKind.EXPR_NUM);
			e.num = v;
			return e;
		}
		if (is_ident_tok(tok))
		{
			Expr* e = alloc_expr(ExprKind.EXPR_VAR);
			e.name = dup_tok(tok);
			e.name_len = tok.len;
			return e;
		}
		*err = EvalErr.ERR_SYNTAX;
		return null;
	}

	if (p.pos >= p.count || tok_eq(p.tokens[p.pos], ")"))
	{
		*err = EvalErr.ERR_SYNTAX;
		return null;
	}
	Token head = p.tokens[p.pos++];

	if (tok_eq(head, "let"))
	{
		if (p.pos >= p.count)
		{
			*err = EvalErr.ERR_SYNTAX;
			return null;
		}
		Token name = p.tokens[p.pos++];
		if (!is_ident_tok(name))
		{
			*err = EvalErr.ERR_SYNTAX;
			return null;
		}
		Expr* val = parse_expr(p, err);
		if (val == null) return null;
		Expr* body = parse_expr(p, err);
		if (body == null)
		{
			free_expr(val);
			return null;
		}
		if (p.pos >= p.count || !tok_eq(p.tokens[p.pos], ")"))
		{
			free_expr(val);
			free_expr(body);
			*err = EvalErr.ERR_SYNTAX;
			return null;
		}
		p.pos++;
		Expr* e = alloc_expr(ExprKind.EXPR_LET);
		e.name = dup_tok(name);
		e.name_len = name.len;
		e.left = val;
		e.right = body;
		return e;
	}

	if (tok_eq(head, "call"))
	{
		if (p.pos >= p.count)
		{
			*err = EvalErr.ERR_SYNTAX;
			return null;
		}
		Token name = p.tokens[p.pos++];
		if (!is_ident_tok(name))
		{
			*err = EvalErr.ERR_SYNTAX;
			return null;
		}
		Expr** args = null;
		usz arg_count = 0;
		usz arg_cap = 0;
		while (p.pos < p.count && !tok_eq(p.tokens[p.pos], ")"))
		{
			Expr* arg = parse_expr(p, err);
			if (arg == null)
			{
				free_arg_list(args, arg_count);
				return null;
			}
			if (arg_count == arg_cap)
			{
				usz next_cap = arg_cap != 0 ? arg_cap * 2 : 4;
				Expr** next = mem::alloc_array(Expr*, next_cap).ptr;
				for (usz k = 0; k < arg_count; k++) next[k] = args[k];
				if (args != null) mem::free(args);
				args = next;
				arg_cap = next_cap;
			}
			args[arg_count++] = arg;
		}
		if (p.pos >= p.count || !tok_eq(p.tokens[p.pos], ")"))
		{
			free_arg_list(args, arg_count);
			*err = EvalErr.ERR_SYNTAX;
			return null;
		}
		p.pos++;
		Expr* e = alloc_expr(ExprKind.EXPR_CALL);
		e.name = dup_tok(name);
		e.name_len = name.len;
		e.args = args;
		e.arg_count = arg_count;
		return e;
	}

	bool is_neg = tok_eq(head, "neg");
	bool is_add = tok_eq(head, "+");
	bool is_sub = tok_eq(head, "-");
	bool is_mul = tok_eq(head, "*");
	bool is_div = tok_eq(head, "/");

	if (is_neg || is_add || is_sub || is_mul || is_div)
	{
		Expr** args = null;
		usz arg_count = 0;
		usz arg_cap = 0;
		while (p.pos < p.count && !tok_eq(p.tokens[p.pos], ")"))
		{
			Expr* arg = parse_expr(p, err);
			if (arg == null)
			{
				free_arg_list(args, arg_count);
				return null;
			}
			if (arg_count == arg_cap)
			{
				usz next_cap = arg_cap != 0 ? arg_cap * 2 : 4;
				Expr** next = mem::alloc_array(Expr*, next_cap).ptr;
				for (usz k = 0; k < arg_count; k++) next[k] = args[k];
				if (args != null) mem::free(args);
				args = next;
				arg_cap = next_cap;
			}
			args[arg_count++] = arg;
		}
		if (p.pos >= p.count || !tok_eq(p.tokens[p.pos], ")"))
		{
			free_arg_list(args, arg_count);
			*err = EvalErr.ERR_SYNTAX;
			return null;
		}
		p.pos++;

		if (is_neg)
		{
			if (arg_count != 1)
			{
				free_arg_list(args, arg_count);
				*err = EvalErr.ERR_ARITY;
				return null;
			}
			Expr* e = alloc_expr(ExprKind.EXPR_NEG);
			e.left = args[0];
			mem::free(args);
			return e;
		}

		if (arg_count != 2)
		{
			free_arg_list(args, arg_count);
			*err = EvalErr.ERR_ARITY;
			return null;
		}
		Expr* e = alloc_expr(ExprKind.EXPR_BIN);
		e.op = is_add ? BinOp.OP_ADD : is_sub ? BinOp.OP_SUB : is_mul ? BinOp.OP_MUL : BinOp.OP_DIV;
		e.left = args[0];
		e.right = args[1];
		mem::free(args);
		return e;
	}

	*err = EvalErr.ERR_SYNTAX;
	return null;
}

struct Binding
{
	char* name;
	usz name_len;
	double value;
}

struct Env
{
	Binding* items;
	usz len;
	usz cap;
}

fn void env_push(Env* env, char* name, usz name_len, double value)
{
	if (env.len == env.cap)
	{
		usz next_cap = env.cap != 0 ? env.cap * 2 : 16;
		Binding* next = mem::alloc_array(Binding, next_cap).ptr;
		for (usz i = 0; i < env.len; i++) next[i] = env.items[i];
		if (env.items != null) mem::free(env.items);
		env.items = next;
		env.cap = next_cap;
	}
	env.items[env.len].name = name;
	env.items[env.len].name_len = name_len;
	env.items[env.len].value = value;
	env.len++;
}

fn bool env_lookup(Env* env, char* name, usz name_len, double* out)
{
	for (usz i = env.len; i > 0; i--)
	{
		Binding b = env.items[i - 1];
		if (b.name_len == name_len)
		{
			bool eq = true;
			for (usz k = 0; k < name_len; k++)
			{
				if (b.name[k] != name[k])
				{
					eq = false;
					break;
				}
			}
			if (eq)
			{
				*out = b.value;
				return true;
			}
		}
	}
	return false;
}

fn double fmin64(double a, double b)
{
	return a < b ? a : b;
}

fn double fmax64(double a, double b)
{
	return a > b ? a : b;
}

fn double eval_expr(Expr* e, Env* env, EvalErr* err)
{
	switch (e.kind)
	{
		case EXPR_NUM:
			return e.num;
		case EXPR_VAR:
			double val = 0.0;
			if (!env_lookup(env, e.name, e.name_len, &val))
			{
				*err = EvalErr.ERR_UNBOUND_VAR;
				return 0.0;
			}
			return val;
		case EXPR_NEG:
			double v = eval_expr(e.left, env, err);
			if (*err != EvalErr.ERR_NONE) return 0.0;
			double out = -v;
			if (!math::is_finite(out))
			{
				*err = EvalErr.ERR_DIV_ZERO;
				return 0.0;
			}
			return out;
		case EXPR_BIN:
			double l = eval_expr(e.left, env, err);
			if (*err != EvalErr.ERR_NONE) return 0.0;
			double r = eval_expr(e.right, env, err);
			if (*err != EvalErr.ERR_NONE) return 0.0;
			double out = 0.0;
			if (e.op == BinOp.OP_ADD)
			{
				out = l + r;
			}
			else if (e.op == BinOp.OP_SUB)
			{
				out = l - r;
			}
			else if (e.op == BinOp.OP_MUL)
			{
				out = l * r;
			}
			else
			{
				if (r == 0.0)
				{
					*err = EvalErr.ERR_DIV_ZERO;
					return 0.0;
				}
				out = l / r;
			}
			if (!math::is_finite(out))
			{
				*err = EvalErr.ERR_DIV_ZERO;
				return 0.0;
			}
			return out;
		case EXPR_LET:
			double val = eval_expr(e.left, env, err);
			if (*err != EvalErr.ERR_NONE) return 0.0;
			env_push(env, e.name, e.name_len, val);
			double res = eval_expr(e.right, env, err);
			env.len--;
			return res;
		case EXPR_CALL:
			usz expected = 0;
			int fn_id = -1;
			if (str_eq_raw(e.name, e.name_len, "abs"))
			{
				expected = 1;
				fn_id = 0;
			}
			else if (str_eq_raw(e.name, e.name_len, "min"))
			{
				expected = 2;
				fn_id = 1;
			}
			else if (str_eq_raw(e.name, e.name_len, "max"))
			{
				expected = 2;
				fn_id = 2;
			}
			else if (str_eq_raw(e.name, e.name_len, "pow"))
			{
				expected = 2;
				fn_id = 3;
			}
			else if (str_eq_raw(e.name, e.name_len, "clamp"))
			{
				expected = 3;
				fn_id = 4;
			}
			else
			{
				*err = EvalErr.ERR_UNKNOWN_FN;
				return 0.0;
			}
			if (e.arg_count != expected)
			{
				*err = EvalErr.ERR_ARITY;
				return 0.0;
			}
			double[3] vals = { 0.0, 0.0, 0.0 };
			for (usz i = 0; i < expected; i++)
			{
				vals[i] = eval_expr(e.args[i], env, err);
				if (*err != EvalErr.ERR_NONE) return 0.0;
			}
			double out = 0.0;
			if (fn_id == 0)
			{
				out = math::abs(vals[0]);
			}
			else if (fn_id == 1)
			{
				out = fmin64(vals[0], vals[1]);
			}
			else if (fn_id == 2)
			{
				out = fmax64(vals[0], vals[1]);
			}
			else if (fn_id == 3)
			{
				out = math::pow(vals[0], vals[1]);
			}
			else
			{
				out = fmin64(fmax64(vals[0], vals[1]), vals[2]);
			}
			if (!math::is_finite(out))
			{
				*err = EvalErr.ERR_DIV_ZERO;
				return 0.0;
			}
			return out;
	}
}

fn char[]? read_all_bytes(String path)
{
	File fh = file::open(path, "rb")!;
	defer (void)fh.close();

	usz cap = 4096;
	usz len = 0;
	char* buf = mem::alloc_array(char, cap).ptr;
	while (true)
	{
		if (len == cap)
		{
			usz next_cap = cap * 2;
			char* next = mem::alloc_array(char, next_cap).ptr;
			for (usz i = 0; i < len; i++) next[i] = buf[i];
			mem::free(buf);
			buf = next;
			cap = next_cap;
		}
		usz? n_res = fh.read(buf[len..cap - 1]);
		if (catch err = n_res)
		{
			if (err == io::EOF) break;
			mem::free(buf);
			return err?;
		}
		if (n_res == 0) break;
		len += n_res;
	}
	return buf[:len];
}

fn int main(String[] args)
{
	if (args.len < 2)
	{
		io::eprintn("Usage: program <input_file>");
		return 1;
	}

	char[]? content_res = read_all_bytes(args[1]);
	if (catch err = content_res)
	{
		io::eprintfn("Failed to open %s", args[1]);
		return 1;
	}
	char[] content = content_res;
	defer mem::free(content.ptr);

	TokenList tokens;
	Env env;
	defer if (tokens.items != null) mem::free(tokens.items);
	defer if (env.items != null) mem::free(env.items);

	usz i = 0;
	usz n = content.len;
	while (i < n)
	{
		usz line_start = i;
		while (i < n && content[i] != '\n') i++;
		usz line_end = i;
		if (i < n && content[i] == '\n') i++;

		while (line_start < line_end && is_space(content[line_start])) line_start++;
		while (line_end > line_start && is_space(content[line_end - 1])) line_end--;
		if (line_start == line_end || content[line_start] == '#') continue;

		tokens.len = 0;
		tokenize(content.ptr + line_start, line_end - line_start, &tokens);

		Parser parser = { tokens.items, tokens.len, 0 };
		EvalErr err = EvalErr.ERR_NONE;
		Expr* expr = parse_expr(&parser, &err);
		if (expr != null && parser.pos != parser.count)
		{
			free_expr(expr);
			expr = null;
			err = EvalErr.ERR_SYNTAX;
		}

		if (expr != null && err == EvalErr.ERR_NONE)
		{
			env.len = 0;
			double val = eval_expr(expr, &env, &err);
			if (err == EvalErr.ERR_NONE)
			{
				double norm = math::abs(val) < 1e-12 ? 0.0 : val;
				io::printfn("ok %.6f", norm);
			}
			else
			{
				io::printfn("error %s", error_tag(err));
			}
		}
		else
		{
			io::printfn("error %s", error_tag(err));
		}

		free_expr(expr);
	}
	return 0;
}
