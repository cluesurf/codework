ApplyTwice := function(fn, value)
    return fn(fn(value));
end;

Print(ApplyTwice(x -> x + 3, 4), "\n");
