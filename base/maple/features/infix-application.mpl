# Neutral operators starting with '&' can be assigned procedures and called infix.
`&divides` := proc(a::integer, b::integer)
    return evalb(b mod a = 0);
end proc:

print(3 &divides 12); # true
print(5 &divides 12); # false
