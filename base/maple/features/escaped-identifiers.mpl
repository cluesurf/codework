# Backtick-quoted names let reserved Maple keywords act as ordinary identifiers.
ReadEscaped := proc()
    local `type`;
    `type` := "widget";
    return `type`;
end proc:

print(ReadEscaped()); # "widget"
