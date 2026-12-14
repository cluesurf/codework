ClassifySign := function(n)
    if n > 0 then
        return "positive";
    elif n < 0 then
        return "negative";
    else
        return "zero";
    fi;
end;

Print(ClassifySign(7), " ", ClassifySign(-3), " ", ClassifySign(0), "\n");
