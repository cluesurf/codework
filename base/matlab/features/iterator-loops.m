% for loops iterate column-wise directly over string and numeric arrays
assert(total_chars(["ant", "bear", "cat"]) == 10);
assert(total_chars(string.empty) == 0);

function total = total_chars(words)
    total = 0;
    for word = words
        total = total + strlength(word);
    end
end
