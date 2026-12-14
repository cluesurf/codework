# Higher-order procedures accept and invoke function parameters directly.
ApplyTwice := proc(fn::procedure, value::numeric)
    return fn(fn(value));
end proc:

print(ApplyTwice(x -> x + 3, 4)); # 10
print(ApplyTwice(x -> x * 2, 3)); # 12
