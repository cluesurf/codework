extends RefCounted

static func is_ident(token: String) -> bool:
	if token.is_empty():
		return false
	var first: int = token.unicode_at(0)
	if not ((first >= 65 and first <= 90) or (first >= 97 and first <= 122) or first == 95):
		return false
	for i in range(1, token.length()):
		var c: int = token.unicode_at(i)
		if not ((c >= 65 and c <= 90) or (c >= 97 and c <= 122) or (c >= 48 and c <= 57) or c == 95):
			return false
	return true

static func is_unsigned_digits(text: String) -> bool:
	if text.is_empty():
		return false
	for i in range(text.length()):
		var c: int = text.unicode_at(i)
		if c < 48 or c > 57:
			return false
	return true

static func is_number_token(token: String) -> bool:
	var body: String = token.substr(1) if token.begins_with("-") else token
	var dot: int = body.find(".")
	if dot == -1:
		return is_unsigned_digits(body)
	var whole: String = body.substr(0, dot)
	var frac: String = body.substr(dot + 1)
	if frac.find(".") != -1:
		return false
	return is_unsigned_digits(whole) and is_unsigned_digits(frac)

static func tokenize(line: String) -> Array[String]:
	var tokens: Array[String] = []
	var i: int = 0
	var n: int = line.length()
	while i < n:
		var c: int = line.unicode_at(i)
		if c == 32 or c == 9 or c == 10 or c == 13:
			i += 1
			continue
		if c == 40 or c == 41:
			tokens.append(line[i])
			i += 1
			continue
		var start: int = i
		while i < n:
			var ch: int = line.unicode_at(i)
			if ch == 32 or ch == 9 or ch == 10 or ch == 13 or ch == 40 or ch == 41:
				break
			i += 1
		tokens.append(line.substr(start, i - start))
	return tokens

static func parse_expr(tokens: Array[String], state: Array) -> Dictionary:
	var pos: int = state[0]
	if pos >= tokens.size():
		return {"err": "syntax_error"}
	var token: String = tokens[pos]
	state[0] = pos + 1
	if token == ")":
		return {"err": "syntax_error"}
	if token != "(":
		if is_number_token(token):
			return {"kind": "num", "val": float(token)}
		if is_ident(token):
			return {"kind": "var", "name": token}
		return {"err": "syntax_error"}

	if state[0] >= tokens.size() or tokens[state[0]] == ")":
		return {"err": "syntax_error"}
	var head: String = tokens[state[0]]
	state[0] += 1

	if head == "let":
		if state[0] >= tokens.size():
			return {"err": "syntax_error"}
		var name: String = tokens[state[0]]
		state[0] += 1
		if not is_ident(name):
			return {"err": "syntax_error"}
		var val_expr: Dictionary = parse_expr(tokens, state)
		if val_expr.has("err"):
			return val_expr
		var body_expr: Dictionary = parse_expr(tokens, state)
		if body_expr.has("err"):
			return body_expr
		if state[0] >= tokens.size() or tokens[state[0]] != ")":
			return {"err": "syntax_error"}
		state[0] += 1
		return {"kind": "let", "name": name, "value": val_expr, "body": body_expr}

	if head == "call":
		if state[0] >= tokens.size():
			return {"err": "syntax_error"}
		var fn_name: String = tokens[state[0]]
		state[0] += 1
		if not is_ident(fn_name):
			return {"err": "syntax_error"}
		var args: Array = []
		while state[0] < tokens.size() and tokens[state[0]] != ")":
			var arg_expr: Dictionary = parse_expr(tokens, state)
			if arg_expr.has("err"):
				return arg_expr
			args.append(arg_expr)
		if state[0] >= tokens.size() or tokens[state[0]] != ")":
			return {"err": "syntax_error"}
		state[0] += 1
		return {"kind": "call", "name": fn_name, "args": args}

	if head == "neg" or head == "+" or head == "-" or head == "*" or head == "/":
		var args: Array = []
		while state[0] < tokens.size() and tokens[state[0]] != ")":
			var arg_expr: Dictionary = parse_expr(tokens, state)
			if arg_expr.has("err"):
				return arg_expr
			args.append(arg_expr)
		if state[0] >= tokens.size() or tokens[state[0]] != ")":
			return {"err": "syntax_error"}
		state[0] += 1
		if head == "neg":
			if args.size() != 1:
				return {"err": "arity_mismatch"}
			return {"kind": "neg", "inner": args[0]}
		if args.size() != 2:
			return {"err": "arity_mismatch"}
		return {"kind": "bin", "op": head, "left": args[0], "right": args[1]}

	return {"err": "syntax_error"}

static func eval_node(node: Dictionary, env: Dictionary) -> Dictionary:
	var kind: String = node["kind"]
	if kind == "num":
		return {"ok": float(node["val"])}
	if kind == "var":
		var name: String = node["name"]
		if not env.has(name):
			return {"err": "unbound_variable"}
		return {"ok": float(env[name])}
	if kind == "neg":
		var res: Dictionary = eval_node(node["inner"], env)
		if res.has("err"):
			return res
		return {"ok": -float(res["ok"])}
	if kind == "bin":
		var lhs_res: Dictionary = eval_node(node["left"], env)
		if lhs_res.has("err"):
			return lhs_res
		var rhs_res: Dictionary = eval_node(node["right"], env)
		if rhs_res.has("err"):
			return rhs_res
		var lhs: float = lhs_res["ok"]
		var rhs: float = rhs_res["ok"]
		var op: String = node["op"]
		var out: float = 0.0
		if op == "+":
			out = lhs + rhs
		elif op == "-":
			out = lhs - rhs
		elif op == "*":
			out = lhs * rhs
		else:
			if rhs == 0.0:
				return {"err": "division_by_zero"}
			out = lhs / rhs
		if is_nan(out) or is_inf(out):
			return {"err": "division_by_zero"}
		return {"ok": out}
	if kind == "let":
		var val_res: Dictionary = eval_node(node["value"], env)
		if val_res.has("err"):
			return val_res
		var child_env: Dictionary = env.duplicate()
		child_env[node["name"]] = val_res["ok"]
		return eval_node(node["body"], child_env)
	if kind == "call":
		var fn_name: String = node["name"]
		var expected: int = -1
		if fn_name == "abs":
			expected = 1
		elif fn_name == "min" or fn_name == "max" or fn_name == "pow":
			expected = 2
		elif fn_name == "clamp":
			expected = 3
		else:
			return {"err": "unknown_function"}
		var args: Array = node["args"]
		if args.size() != expected:
			return {"err": "arity_mismatch"}
		var vals: Array[float] = []
		for arg in args:
			var arg_res: Dictionary = eval_node(arg, env)
			if arg_res.has("err"):
				return arg_res
			vals.append(float(arg_res["ok"]))
		var out: float = 0.0
		if fn_name == "abs":
			out = absf(vals[0])
		elif fn_name == "min":
			out = minf(vals[0], vals[1])
		elif fn_name == "max":
			out = maxf(vals[0], vals[1])
		elif fn_name == "pow":
			out = pow(vals[0], vals[1])
		else:
			out = minf(maxf(vals[0], vals[1]), vals[2])
		if is_nan(out) or is_inf(out):
			return {"err": "division_by_zero"}
		return {"ok": out}
	return {"err": "syntax_error"}

static func evaluate_lines(content: String) -> PackedStringArray:
	var results := PackedStringArray()
	for raw_line in content.split("\n"):
		var line: String = raw_line.strip_edges()
		if line.is_empty() or line.begins_with("#"):
			continue
		var tokens: Array[String] = tokenize(line)
		var state: Array = [0]
		var parsed: Dictionary = parse_expr(tokens, state)
		if parsed.has("err"):
			results.append("error %s" % parsed["err"])
			continue
		if state[0] != tokens.size():
			results.append("error syntax_error")
			continue
		var res: Dictionary = eval_node(parsed, {})
		if res.has("err"):
			results.append("error %s" % res["err"])
		else:
			var val: float = float(res["ok"])
			if absf(val) < 1e-12:
				val = 0.0
			var formatted: String = "%.6f" % val
			if formatted == "-0.000000":
				formatted = "0.000000"
			results.append("ok %s" % formatted)
	return results
