% Keyword-delimited blocks pair function, if, elseif, and else with end
assert(classifySign(5) == "positive");
assert(classifySign(-2) == "negative");
assert(classifySign(0) == "zero");

function label = classifySign(n)
    if n > 0
        label = "positive";
    elseif n < 0
        label = "negative";
    else
        label = "zero";
    end
end
