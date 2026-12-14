terra displayName(nickname : rawstring) : rawstring
    if nickname == nil then
        return "guest"
    end
    return nickname
end

terra demo() : rawstring
    var nickname : rawstring = nil
    return displayName(nickname)
end

print(demo(), displayName(""))
