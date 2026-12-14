package main

import "core:fmt"
import "core:math"
import "core:os"
import "core:strconv"
import "core:strings"

Bin_Op :: enum {
	Add,
	Sub,
	Mul,
	Div,
}

Eval_Error :: enum {
	None,
	Syntax_Error,
	Arity_Mismatch,
	Unbound_Variable,
	Unknown_Function,
	Division_By_Zero,
}

Num_Expr :: struct {
	value: f64,
}

Var_Expr :: struct {
	name: string,
}

Neg_Expr :: struct {
	inner: ^Expr,
}

Bin_Expr :: struct {
	op:    Bin_Op,
	left:  ^Expr,
	right: ^Expr,
}

Let_Expr :: struct {
	name:  string,
	value: ^Expr,
	body:  ^Expr,
}

Call_Expr :: struct {
	name: string,
	args: [dynamic]^Expr,
}

Expr :: union {
	Num_Expr,
	Var_Expr,
	Neg_Expr,
	Bin_Expr,
	Let_Expr,
	Call_Expr,
}

Env_Node :: struct {
	name:  string,
	value: f64,
	next:  ^Env_Node,
}

error_code :: proc(err: Eval_Error) -> string {
	switch err {
	case .Syntax_Error:
		return "syntax_error"
	case .Arity_Mismatch:
		return "arity_mismatch"
	case .Unbound_Variable:
		return "unbound_variable"
	case .Unknown_Function:
		return "unknown_function"
	case .Division_By_Zero:
		return "division_by_zero"
	case .None:
		return ""
	}
	return "syntax_error"
}

free_expr :: proc(e: ^Expr) {
	if e == nil {
		return
	}
	switch &v in e^ {
	case Num_Expr:
	case Var_Expr:
	case Neg_Expr:
		free_expr(v.inner)
	case Bin_Expr:
		free_expr(v.left)
		free_expr(v.right)
	case Let_Expr:
		free_expr(v.value)
		free_expr(v.body)
	case Call_Expr:
		for arg in v.args {
			free_expr(arg)
		}
		delete(v.args)
	}
	free(e)
}

is_ident :: proc(s: string) -> bool {
	if len(s) == 0 {
		return false
	}
	b0 := s[0]
	if !((b0 >= 'A' && b0 <= 'Z') || (b0 >= 'a' && b0 <= 'z') || b0 == '_') {
		return false
	}
	for i := 1; i < len(s); i += 1 {
		b := s[i]
		if !((b >= 'A' && b <= 'Z') || (b >= 'a' && b <= 'z') || (b >= '0' && b <= '9') || b == '_') {
			return false
		}
	}
	return true
}

is_number_token :: proc(s: string) -> bool {
	if len(s) == 0 {
		return false
	}
	i := 0
	if s[0] == '-' {
		i = 1
	}
	if i >= len(s) {
		return false
	}
	has_int := false
	for i < len(s) && s[i] >= '0' && s[i] <= '9' {
		has_int = true
		i += 1
	}
	if !has_int {
		return false
	}
	if i < len(s) && s[i] == '.' {
		i += 1
		has_frac := false
		for i < len(s) && s[i] >= '0' && s[i] <= '9' {
			has_frac = true
			i += 1
		}
		if !has_frac {
			return false
		}
	}
	return i == len(s)
}

tokenize :: proc(line: string) -> [dynamic]string {
	tokens := make([dynamic]string)
	i := 0
	for i < len(line) {
		c := line[i]
		if c == ' ' || c == '\t' || c == '\r' || c == '\n' {
			i += 1
			continue
		}
		if c == '(' || c == ')' {
			append(&tokens, line[i:i + 1])
			i += 1
			continue
		}
		start := i
		for i < len(line) {
			ch := line[i]
			if ch == ' ' || ch == '\t' || ch == '\r' || ch == '\n' || ch == '(' || ch == ')' {
				break
			}
			i += 1
		}
		append(&tokens, line[start:i])
	}
	return tokens
}

parse_expr :: proc(tokens: []string, pos: ^int) -> (^Expr, Eval_Error) {
	if pos^ >= len(tokens) {
		return nil, .Syntax_Error
	}
	tok := tokens[pos^]
	pos^ += 1
	if tok == ")" {
		return nil, .Syntax_Error
	}
	if tok != "(" {
		if is_number_token(tok) {
			if val, ok := strconv.parse_f64(tok); ok {
				e := new(Expr)
				e^ = Num_Expr{value = val}
				return e, .None
			}
			return nil, .Syntax_Error
		}
		if is_ident(tok) {
			e := new(Expr)
			e^ = Var_Expr{name = tok}
			return e, .None
		}
		return nil, .Syntax_Error
	}

	if pos^ >= len(tokens) || tokens[pos^] == ")" {
		return nil, .Syntax_Error
	}
	head := tokens[pos^]
	pos^ += 1

	if head == "let" {
		if pos^ >= len(tokens) {
			return nil, .Syntax_Error
		}
		name := tokens[pos^]
		pos^ += 1
		if !is_ident(name) {
			return nil, .Syntax_Error
		}
		val_expr, err1 := parse_expr(tokens, pos)
		if err1 != .None {
			return nil, err1
		}
		body_expr, err2 := parse_expr(tokens, pos)
		if err2 != .None {
			free_expr(val_expr)
			return nil, err2
		}
		if pos^ >= len(tokens) || tokens[pos^] != ")" {
			free_expr(val_expr)
			free_expr(body_expr)
			return nil, .Syntax_Error
		}
		pos^ += 1
		e := new(Expr)
		e^ = Let_Expr{name = name, value = val_expr, body = body_expr}
		return e, .None
	}

	if head == "call" {
		if pos^ >= len(tokens) {
			return nil, .Syntax_Error
		}
		name := tokens[pos^]
		pos^ += 1
		if !is_ident(name) {
			return nil, .Syntax_Error
		}
		args := make([dynamic]^Expr)
		for pos^ < len(tokens) && tokens[pos^] != ")" {
			arg, err := parse_expr(tokens, pos)
			if err != .None {
				for a in args {
					free_expr(a)
				}
				delete(args)
				return nil, err
			}
			append(&args, arg)
		}
		if pos^ >= len(tokens) || tokens[pos^] != ")" {
			for a in args {
				free_expr(a)
			}
			delete(args)
			return nil, .Syntax_Error
		}
		pos^ += 1
		e := new(Expr)
		e^ = Call_Expr{name = name, args = args}
		return e, .None
	}

	if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/" {
		args := make([dynamic]^Expr)
		defer delete(args)
		for pos^ < len(tokens) && tokens[pos^] != ")" {
			arg, err := parse_expr(tokens, pos)
			if err != .None {
				for a in args {
					free_expr(a)
				}
				return nil, err
			}
			append(&args, arg)
		}
		if pos^ >= len(tokens) || tokens[pos^] != ")" {
			for a in args {
				free_expr(a)
			}
			return nil, .Syntax_Error
		}
		pos^ += 1
		if head == "neg" {
			if len(args) != 1 {
				for a in args {
					free_expr(a)
				}
				return nil, .Arity_Mismatch
			}
			e := new(Expr)
			e^ = Neg_Expr{inner = args[0]}
			return e, .None
		}
		if len(args) != 2 {
			for a in args {
				free_expr(a)
			}
			return nil, .Arity_Mismatch
		}
		op: Bin_Op
		switch head {
		case "+":
			op = .Add
		case "-":
			op = .Sub
		case "*":
			op = .Mul
		case "/":
			op = .Div
		}
		e := new(Expr)
		e^ = Bin_Expr{op = op, left = args[0], right = args[1]}
		return e, .None
	}

	return nil, .Syntax_Error
}

is_finite :: proc(x: f64) -> bool {
	return !math.is_nan(x) && !math.is_inf(x, 0)
}

lookup_env :: proc(env: ^Env_Node, name: string) -> (f64, bool) {
	cur := env
	for cur != nil {
		if cur.name == name {
			return cur.value, true
		}
		cur = cur.next
	}
	return 0.0, false
}

eval_expr :: proc(e: ^Expr, env: ^Env_Node) -> (f64, Eval_Error) {
	switch v in e^ {
	case Num_Expr:
		return v.value, .None
	case Var_Expr:
		val, found := lookup_env(env, v.name)
		if !found {
			return 0.0, .Unbound_Variable
		}
		return val, .None
	case Neg_Expr:
		val, err := eval_expr(v.inner, env)
		if err != .None {
			return 0.0, err
		}
		return -val, .None
	case Bin_Expr:
		l, err1 := eval_expr(v.left, env)
		if err1 != .None {
			return 0.0, err1
		}
		r, err2 := eval_expr(v.right, env)
		if err2 != .None {
			return 0.0, err2
		}
		out: f64
		switch v.op {
		case .Add:
			out = l + r
		case .Sub:
			out = l - r
		case .Mul:
			out = l * r
		case .Div:
			if r == 0.0 {
				return 0.0, .Division_By_Zero
			}
			out = l / r
		}
		if !is_finite(out) {
			return 0.0, .Division_By_Zero
		}
		return out, .None
	case Let_Expr:
		val, err := eval_expr(v.value, env)
		if err != .None {
			return 0.0, err
		}
		binding := Env_Node{name = v.name, value = val, next = env}
		return eval_expr(v.body, &binding)
	case Call_Expr:
		expected := -1
		switch v.name {
		case "abs":
			expected = 1
		case "min", "max", "pow":
			expected = 2
		case "clamp":
			expected = 3
		}
		if expected < 0 {
			return 0.0, .Unknown_Function
		}
		if len(v.args) != expected {
			return 0.0, .Arity_Mismatch
		}
		vals: [3]f64
		for i := 0; i < len(v.args); i += 1 {
			val, err := eval_expr(v.args[i], env)
			if err != .None {
				return 0.0, err
			}
			vals[i] = val
		}
		out: f64
		switch v.name {
		case "abs":
			out = math.abs(vals[0])
		case "min":
			out = min(vals[0], vals[1])
		case "max":
			out = max(vals[0], vals[1])
		case "pow":
			out = math.pow(vals[0], vals[1])
		case "clamp":
			out = min(max(vals[0], vals[1]), vals[2])
		}
		if !is_finite(out) {
			return 0.0, .Division_By_Zero
		}
		return out, .None
	}
	return 0.0, .Syntax_Error
}

main :: proc() {
	if len(os.args) < 2 {
		fmt.eprintln("Usage: program <expressions_file>")
		os.exit(1)
	}

	data, read_err := os.read_entire_file(os.args[1], context.allocator)
	if read_err != nil {
		fmt.eprintf("Failed to read %s\n", os.args[1])
		os.exit(1)
	}
	defer delete(data)

	lines := strings.split_lines(string(data))
	defer delete(lines)

	for raw in lines {
		line := strings.trim_space(raw)
		if len(line) == 0 || strings.has_prefix(line, "#") {
			continue
		}
		tokens := tokenize(line)
		pos := 0
		expr, parse_err := parse_expr(tokens[:], &pos)
		if parse_err != .None {
			fmt.printf("error %s\n", error_code(parse_err))
			delete(tokens)
			continue
		}
		if pos != len(tokens) {
			free_expr(expr)
			fmt.println("error syntax_error")
			delete(tokens)
			continue
		}
		val, eval_err := eval_expr(expr, nil)
		free_expr(expr)
		delete(tokens)
		if eval_err != .None {
			fmt.printf("error %s\n", error_code(eval_err))
		} else {
			if math.abs(val) < 1e-12 {
				val = 0.0
			}
			fmt.printf("ok %.6f\n", val)
		}
	}
}
