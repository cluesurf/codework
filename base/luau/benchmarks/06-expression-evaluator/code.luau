--!strict
type Expression =
	{ kind: "number", value: number }
	| { kind: "variable", name: string }
	| { kind: "negate", operand: Expression }
	| { kind: "binary", operator: string, left: Expression, right: Expression }
	| { kind: "let", name: string, value: Expression, body: Expression }
	| { kind: "call", name: string, arguments: { Expression } }

local Code = {}

local function tokenize(source: string): { string }
	local tokens: { string } = {}
	local length = #source
	local index = 1
	while index <= length do
		local ch = string.sub(source, index, index)
		if string.match(ch, "%s") ~= nil then
			index += 1
		elseif ch == "(" or ch == ")" then
			table.insert(tokens, ch)
			index += 1
		else
			local endIndex = index
			while endIndex <= length and string.match(string.sub(source, endIndex, endIndex), "[%s()]") == nil do
				endIndex += 1
			end
			table.insert(tokens, string.sub(source, index, endIndex - 1))
			index = endIndex
		end
	end
	return tokens
end

local function isIdentifier(token: string): boolean
	return string.match(token, "^[A-Za-z_][A-Za-z0-9_]*$") ~= nil
end

local function isNumber(token: string): boolean
	return string.match(token, "^%-?%d+$") ~= nil or string.match(token, "^%-?%d+%.%d+$") ~= nil
end

local function parseExpression(tokens: { string }, state: { position: number }): (Expression?, string?)
	if state.position > #tokens then
		return nil, "syntax_error"
	end
	local token = tokens[state.position]
	state.position += 1
	if token == ")" then
		return nil, "syntax_error"
	end
	if token ~= "(" then
		if isNumber(token) then
			local parsed = tonumber(token)
			if parsed == nil then
				return nil, "syntax_error"
			end
			return { kind = "number", value = parsed }, nil
		end
		if isIdentifier(token) then
			return { kind = "variable", name = token }, nil
		end
		return nil, "syntax_error"
	end

	if state.position > #tokens or tokens[state.position] == ")" then
		return nil, "syntax_error"
	end
	local head = tokens[state.position]
	state.position += 1

	if head == "let" then
		if state.position > #tokens then
			return nil, "syntax_error"
		end
		local name = tokens[state.position]
		state.position += 1
		if not isIdentifier(name) then
			return nil, "syntax_error"
		end
		local valueExpr, valueErr = parseExpression(tokens, state)
		if valueErr ~= nil or valueExpr == nil then
			return nil, valueErr
		end
		local bodyExpr, bodyErr = parseExpression(tokens, state)
		if bodyErr ~= nil or bodyExpr == nil then
			return nil, bodyErr
		end
		if state.position > #tokens or tokens[state.position] ~= ")" then
			return nil, "syntax_error"
		end
		state.position += 1
		return { kind = "let", name = name, value = valueExpr, body = bodyExpr }, nil
	end

	if head == "call" then
		if state.position > #tokens then
			return nil, "syntax_error"
		end
		local name = tokens[state.position]
		state.position += 1
		if not isIdentifier(name) then
			return nil, "syntax_error"
		end
		local arguments: { Expression } = {}
		while state.position <= #tokens and tokens[state.position] ~= ")" do
			local argExpr, argErr = parseExpression(tokens, state)
			if argErr ~= nil or argExpr == nil then
				return nil, argErr
			end
			table.insert(arguments, argExpr)
		end
		if state.position > #tokens or tokens[state.position] ~= ")" then
			return nil, "syntax_error"
		end
		state.position += 1
		return { kind = "call", name = name, arguments = arguments }, nil
	end

	if head == "neg" or head == "+" or head == "-" or head == "*" or head == "/" then
		local arguments: { Expression } = {}
		while state.position <= #tokens and tokens[state.position] ~= ")" do
			local argExpr, argErr = parseExpression(tokens, state)
			if argErr ~= nil or argExpr == nil then
				return nil, argErr
			end
			table.insert(arguments, argExpr)
		end
		if state.position > #tokens or tokens[state.position] ~= ")" then
			return nil, "syntax_error"
		end
		state.position += 1
		if head == "neg" then
			if #arguments ~= 1 then
				return nil, "arity_mismatch"
			end
			return { kind = "negate", operand = arguments[1] }, nil
		end
		if #arguments ~= 2 then
			return nil, "arity_mismatch"
		end
		return { kind = "binary", operator = head, left = arguments[1], right = arguments[2] }, nil
	end

	return nil, "syntax_error"
end

local function isFinite(value: number): boolean
	return value == value and value ~= math.huge and value ~= -math.huge
end

local function evalNode(node: Expression, environment: { [string]: number }): (number?, string?)
	if node.kind == "number" then
		return node.value, nil
	elseif node.kind == "variable" then
		local bound = environment[node.name]
		if bound == nil then
			return nil, "unbound_variable"
		end
		return bound, nil
	elseif node.kind == "negate" then
		local inner, err = evalNode(node.operand, environment)
		if err ~= nil or inner == nil then
			return nil, err
		end
		return -inner, nil
	elseif node.kind == "binary" then
		local leftVal, leftErr = evalNode(node.left, environment)
		if leftErr ~= nil or leftVal == nil then
			return nil, leftErr
		end
		local rightVal, rightErr = evalNode(node.right, environment)
		if rightErr ~= nil or rightVal == nil then
			return nil, rightErr
		end
		local result = 0
		if node.operator == "+" then
			result = leftVal + rightVal
		elseif node.operator == "-" then
			result = leftVal - rightVal
		elseif node.operator == "*" then
			result = leftVal * rightVal
		else
			if rightVal == 0 then
				return nil, "division_by_zero"
			end
			result = leftVal / rightVal
		end
		if not isFinite(result) then
			return nil, "division_by_zero"
		end
		return result, nil
	elseif node.kind == "let" then
		local bound, err = evalNode(node.value, environment)
		if err ~= nil or bound == nil then
			return nil, err
		end
		local nextEnvironment = table.clone(environment)
		nextEnvironment[node.name] = bound
		return evalNode(node.body, nextEnvironment)
	else
		local values: { number } = {}
		for _, argument in node.arguments do
			local value, err = evalNode(argument, environment)
			if err ~= nil or value == nil then
				return nil, err
			end
			table.insert(values, value)
		end
		local result = 0
		if node.name == "abs" then
			if #values ~= 1 then return nil, "arity_mismatch" end
			result = math.abs(values[1])
		elseif node.name == "min" then
			if #values ~= 2 then return nil, "arity_mismatch" end
			result = math.min(values[1], values[2])
		elseif node.name == "max" then
			if #values ~= 2 then return nil, "arity_mismatch" end
			result = math.max(values[1], values[2])
		elseif node.name == "pow" then
			if #values ~= 2 then return nil, "arity_mismatch" end
			result = values[1] ^ values[2]
		elseif node.name == "clamp" then
			if #values ~= 3 then return nil, "arity_mismatch" end
			result = math.min(math.max(values[1], values[2]), values[3])
		else
			return nil, "unknown_function"
		end
		if not isFinite(result) then
			return nil, "division_by_zero"
		end
		return result, nil
	end
end

function Code.evaluateLine(line: string): (number?, string?)
	local tokens = tokenize(line)
	local state = { position = 1 }
	local ast, err = parseExpression(tokens, state)
	if err ~= nil or ast == nil then
		return nil, err
	end
	if state.position <= #tokens then
		return nil, "syntax_error"
	end
	return evalNode(ast, {})
end

return Code
