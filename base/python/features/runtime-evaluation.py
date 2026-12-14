first_expr = "6 * 7"
second_expr = "10 + 5 * 2"

first_result = eval(first_expr, {"__builtins__": {}}, {})
second_result = eval(second_expr, {"__builtins__": {}}, {})
print(first_result, second_result)
