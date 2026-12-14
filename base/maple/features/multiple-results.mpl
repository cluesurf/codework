# Procedures return multiple values directly as an expression sequence.
DivMod := proc(dividend::integer, divisor::integer)
    return iquo(dividend, divisor), irem(dividend, divisor);
end proc:

quotient, remainder := DivMod(17, 5):
print([quotient, remainder]); # [3, 2]
