# Procedures raise exceptions with error and callers recover with try / catch.
ParsePositive := proc(text::string)
    local value;
    value := parse(text);
    if not type(value, posint) then
        error "non-positive input: %1", text;
    end if;
    return value;
end proc:

SafePositive := proc(text::string)
    try
        return ParsePositive(text);
    catch:
        return 0;
    end try;
end proc:

print(SafePositive("12")); # 12
print(SafePositive("-4")); # 0
