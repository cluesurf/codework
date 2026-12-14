terra classifySign(n : int) : rawstring
    if n > 0 then
        return "positive"
    elseif n < 0 then
        return "negative"
    else
        return "zero"
    end
end

print(classifySign(5), classifySign(-2), classifySign(0))
