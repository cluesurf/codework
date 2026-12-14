# Double an integer by scaling it by two.
DoubleValue := proc(n::integer)
    return 2 * n; # multiply input by 2
end proc:

print(DoubleValue(6));  # 12
print(DoubleValue(-3)); # -6
