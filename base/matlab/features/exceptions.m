% throw raises an MException caught by an enclosing try/catch block
assert(safePositive("12") == 12);
assert(safePositive("-4") == 0);

function value = parsePositive(text)
    parsed = str2double(text);
    if isnan(parsed) || parsed <= 0
        throw(MException("Parse:NonPositive", "Input must be positive."));
    end
    value = parsed;
end

function result = safePositive(text)
    try
        result = parsePositive(text);
    catch
        result = 0;
    end
end
