# The ::seq modifier collects zero or more trailing arguments into an expression sequence.
SumAll := proc(values::seq(integer))
    return add(item, item in [values]);
end proc:

print(SumAll(1, 2, 3, 4)); # 10
print(SumAll());           # 0
