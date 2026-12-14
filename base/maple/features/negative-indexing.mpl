# Negative subscripts index backward from the end of a list (-1 is the last element).
TailPair := proc(items::list)
    return [items[-1], items[-2]];
end proc:

print(TailPair([10, 20, 30, 40, 50])); # [50, 40]
