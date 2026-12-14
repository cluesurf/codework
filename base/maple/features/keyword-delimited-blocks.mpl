# Procedures and conditionals terminate with explicit end proc / end if keywords.
ClassifySign := proc(n::integer)
    if n > 0 then
        return "positive";
    elif n < 0 then
        return "negative";
    else
        return "zero";
    end if;
end proc:

print(ClassifySign(5));  # "positive"
print(ClassifySign(-2)); # "negative"
print(ClassifySign(0));  # "zero"
