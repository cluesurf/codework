on classifySign(n)
    if n > 0 then
        return "positive"
    else if n < 0 then
        return "negative"
    else
        return "zero"
    end if
end classifySign

return {classifySign(5), classifySign(-2), classifySign(0)}
