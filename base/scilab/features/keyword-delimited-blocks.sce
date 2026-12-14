function label = classifySign(n)
    if n > 0 then
        label = "positive";
    elseif n < 0 then
        label = "negative";
    else
        label = "zero";
    end
endfunction

disp([classifySign(5), classifySign(-3), classifySign(0)]);
