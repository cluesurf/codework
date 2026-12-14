# for-in iterates directly over collection elements without manual index arithmetic.
TotalChars := proc(words::list(string))
    local total, word;
    total := 0;
    for word in words do
        total := total + length(word);
    end do;
    return total;
end proc:

print(TotalChars(["ant", "bear", "cat"])); # 10
print(TotalChars([]));                     # 0
