local function eval_expression(expression)
  local chunk, compile_error = load("return " .. expression)
  assert(chunk, compile_error)
  return chunk()
end

print(eval_expression("6 * 7"))
print(eval_expression("10 + 5 * 2"))
