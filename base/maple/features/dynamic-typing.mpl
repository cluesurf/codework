# Runtime values carry their own types, allowing one local slot to hold different types.
DynamicSequence := proc()
    local slot, sum_value, text_len;
    slot := 10;
    sum_value := slot + 5;
    slot := "ten";
    text_len := length(slot);
    return [sum_value, text_len];
end proc:

print(DynamicSequence()); # [15, 3]
