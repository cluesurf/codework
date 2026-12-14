function classifySign (n : int) : string
    if n > 0 then
        result "positive"
    elsif n < 0 then
        result "negative"
    else
        result "zero"
    end if
end classifySign

put classifySign (7), " ", classifySign (-3), " ", classifySign (0)
