# IEEE-754 numeric handlers return Float(infinity) and Float(undefined) for special divisions.
NumericEventHandler(
    division_by_zero = proc(operator, operands, default_value) return default_value; end proc,
    invalid_operation = proc(operator, operands, default_value) return default_value; end proc
):

CircleArea := proc(radius::numeric)
    return evalf(3.141592653589793 * radius * radius);
end proc:

pos_inf := 1.0 / 0.0:
nan_val := 0.0 / 0.0:

print(CircleArea(2.5));           # 19.634954084936208
print(pos_inf);                   # Float(infinity)
print(type(nan_val, undefined));  # true
