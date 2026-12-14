local BUILTIN_ARITY = {
  abs = 1,
  min = 2,
  max = 2,
  pow = 2,
  clamp = 3,
}

local function fail(code)
  error({ code = code }, 0)
end

local function is_finite(x)
  return x == x and x ~= math.huge and x ~= -math.huge
end

local function is_ident(tok)
  return tok:match("^[A-Za-z_][A-Za-z0-9_]*$") ~= nil
end

local function is_number(tok)
  return tok:match("^-?%d+$") ~= nil or tok:match("^-?%d+%.%d+$") ~= nil
end

local function tokenize(line)
  local tokens = {}
  local i = 1
  local len = #line
  while i <= len do
    local ch = line:sub(i, i)
    if ch:match("%s") then
      i = i + 1
    elseif ch == "(" or ch == ")" then
      tokens[#tokens + 1] = ch
      i = i + 1
    else
      local j = i
      while j <= len do
        local c = line:sub(j, j)
        if c:match("%s") or c == "(" or c == ")" then
          break
        end
        j = j + 1
      end
      tokens[#tokens + 1] = line:sub(i, j - 1)
      i = j
    end
  end
  return tokens
end

local function parse_line(line)
  local tokens = tokenize(line)
  local pos = 1
  local total = #tokens

  local function parse_expr()
    if pos > total then
      fail("syntax_error")
    end
    local tok = tokens[pos]
    pos = pos + 1
    if tok == ")" then
      fail("syntax_error")
    end
    if tok ~= "(" then
      if is_number(tok) then
        return { kind = "num", value = tonumber(tok) }
      end
      if is_ident(tok) then
        return { kind = "var", name = tok }
      end
      fail("syntax_error")
    end

    if pos > total or tokens[pos] == ")" then
      fail("syntax_error")
    end
    local head = tokens[pos]
    pos = pos + 1

    if head == "let" then
      if pos > total then fail("syntax_error") end
      local name = tokens[pos]
      pos = pos + 1
      if not is_ident(name) then fail("syntax_error") end
      local val_expr = parse_expr()
      local body_expr = parse_expr()
      if pos > total or tokens[pos] ~= ")" then fail("syntax_error") end
      pos = pos + 1
      return { kind = "let", name = name, value = val_expr, body = body_expr }
    end

    if head == "call" then
      if pos > total then fail("syntax_error") end
      local name = tokens[pos]
      pos = pos + 1
      if not is_ident(name) then fail("syntax_error") end
      local args = {}
      while pos <= total and tokens[pos] ~= ")" do
        args[#args + 1] = parse_expr()
      end
      if pos > total or tokens[pos] ~= ")" then fail("syntax_error") end
      pos = pos + 1
      return { kind = "call", name = name, args = args }
    end

    if head == "neg" or head == "+" or head == "-" or head == "*" or head == "/" then
      local args = {}
      while pos <= total and tokens[pos] ~= ")" do
        args[#args + 1] = parse_expr()
      end
      if pos > total or tokens[pos] ~= ")" then fail("syntax_error") end
      pos = pos + 1
      if head == "neg" then
        if #args ~= 1 then fail("arity_mismatch") end
        return { kind = "neg", expr = args[1] }
      end
      if #args ~= 2 then fail("arity_mismatch") end
      return { kind = "bin", op = head, left = args[1], right = args[2] }
    end

    fail("syntax_error")
  end

  local expr = parse_expr()
  if pos ~= total + 1 then
    fail("syntax_error")
  end
  return expr
end

local function evaluate(expr, env)
  local kind = expr.kind
  if kind == "num" then
    return expr.value
  elseif kind == "var" then
    local val = env[expr.name]
    if val == nil then
      fail("unbound_variable")
    end
    return val
  elseif kind == "neg" then
    return -evaluate(expr.expr, env)
  elseif kind == "bin" then
    local l = evaluate(expr.left, env)
    local r = evaluate(expr.right, env)
    local out
    if expr.op == "+" then
      out = l + r
    elseif expr.op == "-" then
      out = l - r
    elseif expr.op == "*" then
      out = l * r
    else
      if r == 0.0 then fail("division_by_zero") end
      out = l / r
    end
    if not is_finite(out) then fail("division_by_zero") end
    return out
  elseif kind == "let" then
    local val = evaluate(expr.value, env)
    local child = {}
    for k, v in pairs(env) do child[k] = v end
    child[expr.name] = val
    return evaluate(expr.body, child)
  elseif kind == "call" then
    local expected = BUILTIN_ARITY[expr.name]
    if expected == nil then fail("unknown_function") end
    if #expr.args ~= expected then fail("arity_mismatch") end
    local vals = {}
    for i = 1, #expr.args do
      vals[i] = evaluate(expr.args[i], env)
    end
    local out
    if expr.name == "abs" then
      out = math.abs(vals[1])
    elseif expr.name == "min" then
      out = math.min(vals[1], vals[2])
    elseif expr.name == "max" then
      out = math.max(vals[1], vals[2])
    elseif expr.name == "pow" then
      out = vals[1] ^ vals[2]
    else
      out = math.min(math.max(vals[1], vals[2]), vals[3])
    end
    if not is_finite(out) then fail("division_by_zero") end
    return out
  end
  fail("syntax_error")
end

local file_path = arg[1]
if not file_path then
  io.stderr:write("Usage: main.lua <input_file>\n")
  os.exit(1)
end

local handle, err = io.open(file_path, "r")
if not handle then
  io.stderr:write("Failed to open file: " .. tostring(err) .. "\n")
  os.exit(1)
end

local output = {}
for raw in handle:lines() do
  local line = raw:match("^%s*(.-)%s*$")
  if #line > 0 and line:sub(1, 1) ~= "#" then
    local ok, res = pcall(function()
      return evaluate(parse_line(line), {})
    end)
    if ok then
      local normalized = math.abs(res) < 1e-12 and 0.0 or res
      output[#output + 1] = string.format("ok %.6f", normalized)
    elseif type(res) == "table" and res.code then
      output[#output + 1] = "error " .. res.code
    else
      output[#output + 1] = "error syntax_error"
    end
  end
end
handle:close()

if #output > 0 then
  io.stdout:write(table.concat(output, "\n") .. "\n")
end
