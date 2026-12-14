function value = parsePositive(text)
    value = strtod(text);
    if isnan(value) | value <= 0 then
        error("Input must be positive");
    end
endfunction

function result = safeParse(text)
    try
        result = parsePositive(text);
    catch
        result = 0;
    end
endfunction

disp([safeParse("-4"), safeParse("12")]); // 0  12
