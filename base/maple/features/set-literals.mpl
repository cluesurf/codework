# Curly-brace set literals deduplicate repeated members automatically upon construction.
UniqueTagCount := proc()
    local tags;
    tags := {"red", "blue", "red", "green"};
    return nops(tags);
end proc:

print(UniqueTagCount()); # 3
